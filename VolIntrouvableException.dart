class VolIntrouvableException implements Exception{

  final String message;
  VolIntrouvableException(this.message);

  @override
  String toString() => "Vol introuvable: $message";
}