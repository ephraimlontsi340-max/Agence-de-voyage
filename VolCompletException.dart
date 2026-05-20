class VolCompletException implements Exception{

  final String message;
  VolCompletException(this.message);

  @override
  String toString() => "Vol complet: $message";
}