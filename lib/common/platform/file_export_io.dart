import 'dart:io';

import 'package:country_stats_flutter/common/platform/export_result.dart';
import 'package:path_provider/path_provider.dart';

Future<ExportResult> exportTextFile({
  required String fileName,
  required String content,
  String mimeType = 'application/json',
}) async {
  try {
    final dir =
        await getDownloadsDirectory() ??
        await getApplicationDocumentsDirectory();
    final file = File('${dir.path}${Platform.pathSeparator}$fileName');
    await file.writeAsString(content);
    return ExportSavedToPath(file.path);
  } on UnsupportedError {
    return const ExportUnsupported();
  } catch (e) {
    return ExportFailure(e.toString());
  }
}
