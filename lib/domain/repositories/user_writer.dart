import '../entities/user.dart';

/// Interface for writing user data
abstract class UserWriter {
  /// Creates a new user
  /// Returns the created user with generated ID
  Future<User> createUser(User user);

  /// Updates an existing user
  /// Returns the updated user
  Future<User> updateUser(User user);

  /// Deletes a user by ID
  /// Returns true if deletion was successful
  Future<bool> deleteUser(String id);
}
