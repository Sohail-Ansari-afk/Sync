class AppConstants {
  // App Information
  static const String appName = 'Music Reels';
  static const String appTagline = 'Scroll. Listen. Share.';
  static const String appVersion = '1.0.0';
  
  // Authentication
  static const String termsAndConditionsUrl = 'https://example.com/terms';
  static const String privacyPolicyUrl = 'https://example.com/privacy';
  
  // UI Constants - Following Apple Design Guidelines
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double borderRadius = 12.0;
  
  // Apple Guidelines: Minimum 44pt x 44pt touch targets
  static const double buttonHeight = 44.0;
  static const double minTouchTarget = 44.0;
  
  // Apple Guidelines: Text should be at least 11pt
  static const double minTextSize = 11.0;
  static const double bodyTextSize = 16.0;
  static const double titleTextSize = 20.0;
  static const double headlineTextSize = 24.0;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Music Genres
  static const List<String> musicGenres = [
    'Pop',
    'Rock',
    'Hip Hop',
    'R&B',
    'Electronic',
    'Jazz',
    'Classical',
    'Country',
    'Reggae',
    'Blues',
    'Folk',
    'Alternative',
    'Indie',
    'Metal',
    'Punk',
    'Funk',
    'Soul',
    'Gospel',
    'Latin',
    'World',
  ];
}
