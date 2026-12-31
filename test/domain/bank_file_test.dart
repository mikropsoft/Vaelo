import 'package:flutter_test/flutter_test.dart';
import 'package:vaelo/features/finance/domain/bank_file.dart';
import 'package:vaelo/features/finance/domain/finance.dart';

/// Formats that banks and money apps agree on.
void main() {
  List<(String, int, String)> read(String text, {bool monthFirst = false}) => [
    for (final draft in (BankFile.read(text, monthFirst: monthFirst)! as BankList).payments)
      (
        draft.day.iso,
        (draft.kind == EntryKind.income ? draft.amount : -draft.amount) ~/ 10,
        draft.description,
      ),
  ];

  test('OFX, with and without tags at the end', () {
    expect(
      read('''
OFXHEADER:100
<OFX><BANKACCTFROM><ACCTID>12345</BANKACCTFROM><BANKTRANLIST>
<STMTTRN><TRNTYPE>DEBIT<DTPOSTED>20260703120000[0:GMT]<TRNAMT>-23.45<FITID>1<NAME>REWE &amp; Co<MEMO>Rewe &amp; co
<STMTTRN>
<TRNTYPE>CREDIT</TRNTYPE>
<DTPOSTED>20260701</DTPOSTED>
<TRNAMT>2500.00</TRNAMT>
<NAME>ACME</NAME>
<MEMO>Salary July</MEMO>
</STMTTRN>
</BANKTRANLIST><LEDGERBAL><BALAMT>99.00</LEDGERBAL></OFX>
'''),
      [('2026-07-03', -2345, 'REWE & Co'), ('2026-07-01', 250000, 'ACME · Salary July')],
    );
  });

  test('CAMT, whatever the namespace is called', () {
    const entry = '''
<ns:Ntry><ns:Amt Ccy="EUR">12.5</ns:Amt><ns:CdtDbtInd>DBIT</ns:CdtDbtInd>
<ns:Sts><ns:Cd>BOOK</ns:Cd></ns:Sts>
<ns:BookgDt><ns:Dt>2026-07-03</ns:Dt></ns:BookgDt>
<ns:NtryDtls><ns:TxDtls><ns:RltdPties><ns:Dbtr><ns:Nm>Ada</ns:Nm></ns:Dbtr>
<ns:Cdtr><ns:Pty><ns:Nm>Book shop</ns:Nm></ns:Pty></ns:Cdtr></ns:RltdPties>
<ns:RmtInf><ns:Ustrd>Invoice 4711</ns:Ustrd></ns:RmtInf></ns:TxDtls></ns:NtryDtls></ns:Ntry>''';
    final pending = entry.replaceAll('BOOK<', 'PDNG<');
    final income = entry
        .replaceAll('ns:', '')
        .replaceAll('DBIT', 'CRDT')
        .replaceAll('<Dt>2026-07-03</Dt>', '<DtTm>2026-07-04T10:00:00</DtTm>');
    expect(read('<ns:Document>$entry$pending$income</ns:Document>'), [
      ('2026-07-03', -1250, 'Book shop · Invoice 4711'),
      ('2026-07-04', 1250, 'Ada · Invoice 4711'),
    ]);
  });

  test('MT940, from Germany and from elsewhere', () {
    expect(
      read('''
:20:START
:25:50010517/0123456789
:28C:1/1
:60F:C260630EUR100,00
:61:2607030703D23,45NMSCNONREF
:86:105?00SEPA-LASTSCHRIFT?20EREF+123SVWZ+Einkauf vom 2.7.
?21 Danke?32REWE SAGT?33 DANKE
:61:260704C10,NTRFNONREF
:86:Refund
for the book
:61:260705RD5,00NTRF
:62F:C260705EUR91,55
-
'''),
      [
        ('2026-07-03', -2345, 'REWE SAGT DANKE · Einkauf vom 2.7. Danke'),
        ('2026-07-04', 1000, 'Refund for the book'),
        ('2026-07-05', 500, ''),
      ],
    );
  });

  test('QIF, with dates of any order and without lists that are no payments', () {
    const file = '''
!Type:Cat
NGroceries
E
^
!Type:Bank
D7/ 3'26
T-1,234.50
PCorner shop
MBread
^
D7/15/2026
T10
^
''';
    expect(read(file), [
      ('2026-07-03', -123450, 'Corner shop · Bread'),
      ('2026-07-15', 1000, ''),
    ]);
    const short = '!Type:CCard\nD03/04/2026\nT-5.00\nPCafé\n^';
    expect(read(short).single.$1, '2026-04-03');
    expect(read(short, monthFirst: true).single.$1, '2026-03-04');
  });

  test('a table still asks what its columns mean', () {
    const file = 'Date;Text;Amount\n03.07.2026;Bread;-2,50\n04.07.2026;Milk;-1,20\n';
    final table = BankFile.read(file)! as BankTable;
    expect(table.plan.amount, 2);
    expect(table.mark, (BankFile.read('$file\n05.07.2026;Tea;-3,00\n')! as BankTable).mark);
    expect(BankFile.read('Hello'), isNull);
    expect(BankFile.read('<OFX><STMTTRN></OFX>'), isNull);
  });
}
