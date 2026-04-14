class AppConstants {
  // App Info
  static const String appName = 'ELIXER';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'Smart EV Charging Ecosystem';

  // Firestore Collections
  static const String usersCollection = 'users';
  static const String stationsCollection = 'stations';
  static const String sessionsCollection = 'sessions';
  static const String transactionsCollection = 'transactions';

  // SharedPreferences Keys
  static const String keyOnboardingDone = 'onboarding_done';
  static const String keyUserUid = 'user_uid';
  static const String keyThemeMode = 'theme_mode';

  // Map Defaults (Mumbai)
  static const double defaultLat = 19.0760;
  static const double defaultLng = 72.8777;
  static const double defaultZoom = 13.0;

  // Pricing
  static const double pricePerKwh = 12.5; // INR
  static const double sessionStartFee = 5.0; // INR

  // UPI
  static const String upiId = 'elixer@upi';
  static const String merchantName = 'ELIXER EV';

  // Quick topup amounts
  static const List<int> quickAmounts = [100, 250, 500, 1000];

  // Connector types
  static const List<String> connectorTypes = ['CCS2', 'CHAdeMO', 'Type2', 'GB/T', 'Type1'];

  // Station status
  static const String statusAvailable = 'available';
  static const String statusBusy = 'busy';
  static const String statusOffline = 'offline';
}
