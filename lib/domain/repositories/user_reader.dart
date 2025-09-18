import '../entities/user.dart';

/// Interface for reading user data
abstract class UserReader {
  /// Gets all users
  /// Returns a list of all users
  Future<List<User>> getUsers();

  /// Gets a user by ID
  /// Returns the user if found, null otherwise
  Future<User?> getUserById(String id);
}
