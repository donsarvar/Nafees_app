abstract final class AppConfig {
  static const String appName = 'NAFEES';
  static const String apiBaseUrl = String.fromEnvironment(
    'NAFEES_API_BASE_URL',
    defaultValue: 'https://api.nafees.uz/api/v1',
  );
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 20);
}
