import 'dart:io';

Future<String> saveTaskCalendarFile({
  required String filename,
  required String contents,
}) async {
  final home =
      Platform.environment['USERPROFILE'] ??
      Platform.environment['HOME'] ??
      Directory.current.path;
  final separator = Platform.pathSeparator;
  final downloads = Directory('$home${separator}Downloads');
  if (!await downloads.exists()) {
    await downloads.create(recursive: true);
  }

  final file = File('${downloads.path}$separator$filename');
  await file.writeAsString(contents, flush: true);
  return file.path;
}
