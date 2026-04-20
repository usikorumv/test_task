class AppConstants {
  static const String baseUrl = 'https://newsapi.org/v2';
  static const String newsEndpoint = '/top-headlines';
  static const String country = 'us';
  static const String newsApiKey = String.fromEnvironment(
    'NEWS_API_KEY',
    defaultValue: '',
  );

  const AppConstants._();
}
