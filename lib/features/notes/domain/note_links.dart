/// Web addresses inside of a text.
typedef TextLink = ({int start, int end, Uri uri});

final _link = RegExp(r'(?:https?://|www\.)[^\s<>"«»“”]+', caseSensitive: false);
const _pairs = {')': '(', ']': '[', '}': '{'};

List<TextLink> linksIn(String text) => [
  for (final match in _link.allMatches(text))
    if (_withoutEnd(match[0]!) case final address)
      if (Uri.tryParse(address.toLowerCase().startsWith('http') ? address : 'https://$address')
          case final uri? when uri.host.contains('.') && !uri.host.endsWith('.'))
        (start: match.start, end: match.start + address.length, uri: uri),
];

/// What ends the sentence does not belong to the address, nor does a bracket
/// that was opened before it.
String _withoutEnd(String address) {
  var end = address.length;
  while (end > 0) {
    final last = address[end - 1];
    if (_pairs[last] case final open?) {
      final part = address.substring(0, end);
      if (last.allMatches(part).length <= open.allMatches(part).length) break;
    } else if (!".,;:!?…'’*_".contains(last)) {
      break;
    }
    end--;
  }
  return address.substring(0, end);
}
