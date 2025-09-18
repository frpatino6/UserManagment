import '../../core/errors/exceptions.dart';
import '../repositories/user_repository.dart';

/// Use case for deleting a user
class DeleteUser {
  DeleteUser(this.repository);
  final UserRepository repository;

  /// Deletes a user by ID
  /// Returns true if deletion was successful, throws an exception if deletion fails
  Future<bool> call(String userId) async {
    // Validate input
    if (userId.isEmpty) {
      throw const ValidationException(message: 'User ID cannot be empty');
    }

    return repository.deleteUser(userId);
  }
}
