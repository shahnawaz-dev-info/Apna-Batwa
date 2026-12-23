import 'dart:typed_data';

Future<void> exportBytesOrFile({
  required String filename,
  required Uint8List bytes,
  required String mimeType,
  required String shareSubject,
  required String shareText,
}) async {
  throw UnsupportedError('File export is not supported on this platform.');
}

Future<String> readPickedFileAsString({
  Uint8List? bytes,
  String? path,
}) async {
  throw UnsupportedError('File reading is not supported on this platform.');
}
