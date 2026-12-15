sealed class ExportResult {
  const ExportResult();
}

final class ExportSavedToPath extends ExportResult {
  final String path;
  const ExportSavedToPath(this.path);
}

final class ExportDownloaded extends ExportResult {
  final String fileName;
  const ExportDownloaded(this.fileName);
}

final class ExportUnsupported extends ExportResult {
  const ExportUnsupported();
}

final class ExportFailure extends ExportResult {
  final String message;
  const ExportFailure(this.message);
}
