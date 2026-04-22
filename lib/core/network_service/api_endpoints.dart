class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://bonyankop.runasp.net';

  /// User (Auth) — relative paths فقط
  static const String signUp = '/api/User/signup';
  static const String logIn = '/api/User/login';
  static const String socialLoginWithGoogle = '/api/User/social-login';
  static const String logout = '/api/User/logout';
  static const String verify = '/api/User/verify';
  static const String resetPassword = '/api/User/reset-password';

  /// Profile
  static const String getProfile = '/api/Profile';
  static const String updateProfile = '/api/Profile';
  static const String updatePassword = '/api/Profile/change-password';
  static const String deactivateProfile = '/api/Profile/deactivate';

  /// Diagnostic
  static const String analyzeImage = '/api/Diagnostic/analyze';
  static const String getMyDiagnostic = '/api/Diagnostic/my-diagnostics';
  static const String getRecentDiagnostic = '/api/Diagnostic/recent';
  static const String getStatistics = '/api/Diagnostic/statistics';

  static String getDiagnosticById(String id) => '/api/Diagnostic/$id';
  static String getByRiskLevel(String level) => '/api/Diagnostic/risk-level/$level';
  static String getByCategory(String category) => '/api/Diagnostic/by-category/$category';

  /// Provider
  static const String createProviderAccount = '/api/ProviderProfile';
}