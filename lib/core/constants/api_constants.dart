class ApiConstants {
  static const String baseUrl = 'https://pixabay.com/api/';
  // API Key injected via --dart-define
  static const String apiKey = String.fromEnvironment('PIXABAY_API_KEY');
}
