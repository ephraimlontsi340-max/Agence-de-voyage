class PassagerDejaExistantException implements Exception {

  final String message;
  PassagerDejaExistantException(this.message);

  @override
  String toString() => "Passager deja existant: $message";
}