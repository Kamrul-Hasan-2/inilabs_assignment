class AppConfig {
  static const String baseUrl = 'https://api.github.com';
  static String getUserUrl(String username) => '$baseUrl/users/$username';
  static String getUserReposUrl(String username) => '$baseUrl/users/$username/repos';
  static const String appName = 'GitHub Repo Viewer';
  static const int itemsPerPage = 30;
  static const String usernameKey = 'username';
  static const String themeModeKey = 'theme_mode';
}
