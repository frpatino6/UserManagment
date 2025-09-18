/// Application constants
class AppConstants {
  // Storage Keys
  static const String usersStorageKey = 'users';
  static const String addressesStorageKey = 'addresses';
  
  // Validation
  static const int minNameLength = 2;
  static const int maxNameLength = 50;
  static const int minAddressLength = 5;
  static const int maxAddressLength = 200;
  
  // Date
  static const int minAge = 0;
  static const int maxAge = 120;
  
  // UI
  static const double defaultPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  
  // Animation
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);
}
