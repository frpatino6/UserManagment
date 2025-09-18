import '../../core/errors/exceptions.dart';
import '../entities/user.dart';
import '../repositories/user_repository.dart';

/// Use case for updating an existing user
class UpdateUser {
  UpdateUser(this.repository);
  final UserRepository repository;

  /// Updates an existing user
  /// Returns the updated user or throws an exception if update fails
  Future<User> call(User user) async {
    // Validate input
    if (user.id.isEmpty) {
      throw const ValidationException(message: 'User ID cannot be empty');
    }
    if (user.firstName.trim().isEmpty) {
      throw const ValidationException(message: 'First name cannot be empty');
    }
    if (user.lastName.trim().isEmpty) {
      throw const ValidationException(message: 'Last name cannot be empty');
    }
    if (user.dateOfBirth.isAfter(DateTime.now())) {
      throw const ValidationException(
          message: 'Date of birth cannot be in the future');
    }

    // Update the updatedAt timestamp
    final updatedUser = user.copyWith(updatedAt: DateTime.now());

    return repository.updateUser(updatedUser);
  }
}
