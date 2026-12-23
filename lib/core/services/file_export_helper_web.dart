import 'dart:convert';
import 'dart:js_interop';
import 'dart:typed_data';

@JS('apnaBatwaDownloadFile')
external void _apnaBatwaDownloadFile(
  JSString filename,
  JSString content,
  JSString mimeType,
);

Future<void> exportBytesOrFile({
  required String filename,
  required Uint8List bytes,
  required String mimeType,
  required String shareSubject,
  required String shareText,
}) async {
  final content = utf8.decode(bytes);
  _apnaBatwaDownloadFile(filename.toJS, content.toJS, mimeType.toJS);
}

Future<String> readPickedFileAsString({
  Uint8List? bytes,
  String? path,
}) async {
  if (bytes != null) {
    return utf8.decode(bytes);
  }
  throw StateError('Could not read file bytes on web.');
}
