/// Build-time environment configuration supplied through --dart-define.
class Environment {
  Environment._();

  static const String apiUrl = String.fromEnvironment('API_URL');
}
