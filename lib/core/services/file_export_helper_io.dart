import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

Future<void> exportBytesOrFile({
  required String filename,
  required Uint8List bytes,
  required String mimeType,
  required String shareSubject,
  required String shareText,
}) async {
  final tempDir = await getTemporaryDirectory();
  final file = File('${tempDir.path}/$filename');
  await file.writeAsBytes(bytes, flush: true);

  await Share.shareXFiles(
    [XFile(file.path, mimeType: mimeType)],
    subject: shareSubject,
    text: shareText,
  );
}

Future<String> readPickedFileAsString({
  Uint8List? bytes,
  String? path,
}) async {
  if (bytes != null) {
    return utf8.decode(bytes);
  }
  if (path != null) {
    return File(path).readAsString();
  }
  throw StateError('No file bytes or path available.');
}
