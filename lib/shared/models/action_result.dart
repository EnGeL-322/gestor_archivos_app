class ActionResult<T> {
  const ActionResult._({this.data, this.message, required this.isSuccess});

  final T? data;
  final String? message;
  final bool isSuccess;

  factory ActionResult.success([T? data]) => ActionResult._(data: data, isSuccess: true);
  factory ActionResult.failure(String message) => ActionResult._(message: message, isSuccess: false);
}
