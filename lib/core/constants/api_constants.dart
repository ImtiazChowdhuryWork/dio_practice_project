class ApiConstants {
  ApiConstants._();

  // The practice Go server (port 8081).
  // The phone reaches it through: adb reverse tcp:8081 tcp:8081
  static const String baseUrl = 'http://localhost:8081/api';

  // Auth endpoints (paths added after baseUrl)
  static const String signUp = '/signup';
  static const String signIn = '/login';
  static const String refresh = '/refresh';
}
