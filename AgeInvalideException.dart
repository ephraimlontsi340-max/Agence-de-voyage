class AgeInvalideException implements Exception {

  final String message;
  AgeInvalideException(this.message);

  @override
  String toString() => "Age invalide: $message";
}