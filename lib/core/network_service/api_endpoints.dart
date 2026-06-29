class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'https://bonyankop.runasp.net';

  /// Auth
  static const String signUp = '/api/User/signup';
  static const String logIn = '/api/User/login';
  static const String socialLogin = '/api/User/social-login';
  static const String verify = '/api/User/verify';
  static const String resetPassword = '/api/User/reset-password';
  static const String logout = '/api/User/logout';

  /// Profile
  static const String profile = '/api/Profile';
  static const String uploadProfileImage = '/api/Profile/upload-image';
  static const String changePassword = '/api/Profile/change-password';
  static const String deactivateAccount = '/api/Profile/deactivate';

  /// Diagnostic
  static const String analyze = 'https://nourgad12-structural-damage-detection1.hf.space/predict';
  static const String diagnosticById = '/api/Diagnostic/{id}';
  static const String myDiagnostics = '/api/Diagnostic/my-diagnostics';
  static const String recentDiagnostics = '/api/Diagnostic/recent';

  /// Provider
  static const String createProviderAccount = '/api/ProviderProfile';
}
