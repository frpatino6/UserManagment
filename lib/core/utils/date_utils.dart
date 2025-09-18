import 'package:intl/intl.dart';

/// Utility class for date operations
class DateUtils {
  /// Formats a date to a readable string
  static String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  /// Formats a date to a string for display in forms
  static String formatDateForDisplay(DateTime date) {
    return DateFormat('dd de MMMM de yyyy', 'es').format(date);
  }

  /// Parses a date string to DateTime
  static DateTime? parseDate(String dateString) {
    try {
      return DateFormat('dd/MM/yyyy').parse(dateString);
    } catch (e) {
      return null;
    }
  }

  /// Calculates age from birth date
  static int calculateAge(DateTime birthDate) {
    final now = DateTime.now();
    int age = now.year - birthDate.year;
    
    if (now.month < birthDate.month || 
        (now.month == birthDate.month && now.day < birthDate.day)) {
      age--;
    }
    
    return age;
  }

  /// Gets the minimum date for date picker (120 years ago)
  static DateTime getMinDate() {
    final now = DateTime.now();
    return DateTime(now.year - 120, now.month, now.day);
  }

  /// Gets the maximum date for date picker (today)
  static DateTime getMaxDate() {
    return DateTime.now();
  }
}
