import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;

Future<String> windowsReceiptText(Uint8List bytes) async {
  final dir = await Directory.systemTemp.createTemp('verifin_receipt_');
  try {
    final file = File(p.join(dir.path, 'receipt'));
    await file.writeAsBytes(bytes);
    final result = await Process.run(
      p.join(p.dirname(Platform.resolvedExecutable), 'verifin_media.exe'),
      ['ocr', file.path],
      stdoutEncoding: utf8,
    );
    if (result.exitCode != 0) {
      throw StateError('Windows OCR exit code ${result.exitCode}');
    }
    return (result.stdout as String).trim();
  } finally {
    await dir.delete(recursive: true);
  }
}
