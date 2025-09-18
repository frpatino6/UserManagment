import 'package:shared_preferences/shared_preferences.dart';

/// Service for managing local storage
class StorageService {
  static SharedPreferences? _prefs;

  /// Gets the SharedPreferences instance
  /// Initializes it if not already initialized
  static Future<SharedPreferences> get prefs async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  /// Gets the SharedPreferences instance synchronously
  /// Returns null if not initialized
  static SharedPreferences? get prefsSync => _prefs;

  /// Initializes the storage service
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }
}
