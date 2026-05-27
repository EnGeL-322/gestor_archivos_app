class FileOperationException implements Exception {
  const FileOperationException(this.message);

  final String message;

  @override
  String toString() => message;
}
