import 'dart:io';

/// The version and the number behind it, as Flutter reads them.
({String version, String build}) appVersion() {
  final match = RegExp(
    r'^version: (\d+\.\d+\.\d+)\+(\d+)\r?$',
    multiLine: true,
  ).firstMatch(File('pubspec.yaml').readAsStringSync())!;
  return (version: match.group(1)!, build: match.group(2)!);
}
