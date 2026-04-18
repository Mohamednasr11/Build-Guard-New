// ─── App Settings Model ──────────────────────────────────────────────────────
// Add any new setting here and it will automatically appear in the Settings screen

class AppSettings {
  // General
  final String language;
  final bool isDarkMode;

  // Notifications
  final bool pushNotifications;
  final bool emailAlerts;

  // About
  final String appVersion;

  const AppSettings({
    this.language = 'English',
    this.isDarkMode = false,
    this.pushNotifications = true,
    this.emailAlerts = false,
    this.appVersion = 'v1.0.2',
  });

  AppSettings copyWith({
    String? language,
    bool? isDarkMode,
    bool? pushNotifications,
    bool? emailAlerts,
    String? appVersion,
  }) {
    return AppSettings(
      language: language ?? this.language,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      pushNotifications: pushNotifications ?? this.pushNotifications,
      emailAlerts: emailAlerts ?? this.emailAlerts,
      appVersion: appVersion ?? this.appVersion,
    );
  }

  // ─── Supported Languages ─────────────────────────────────────────────
  // Add more languages here to extend the picker
  static const List<String> supportedLanguages = [
    'English',
    'Arabic',
    'French',
    'German',
    'Spanish',
  ];
}
