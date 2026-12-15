import 'dart:js_interop';

import 'package:country_stats_flutter/common/platform/export_result.dart';
import 'package:web/web.dart' as web;

Future<ExportResult> exportTextFile({
  required String fileName,
  required String content,
  String mimeType = 'application/json',
}) async {
  try {
    final blob = web.Blob(
      [content.toJS].toJS,
      web.BlobPropertyBag(type: '$mimeType;charset=utf-8'),
    );
    final url = web.URL.createObjectURL(blob);
    final anchor = web.HTMLAnchorElement()
      ..href = url
      ..download = fileName
      ..style.display = 'none';
    web.document.body?.append(anchor);
    anchor.click();
    anchor.remove();
    web.URL.revokeObjectURL(url);
    return ExportDownloaded(fileName);
  } catch (e) {
    return ExportFailure(e.toString());
  }
}
