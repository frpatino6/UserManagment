import '../entities/user.dart';
import '../repositories/user_repository.dart';

/// Use case for getting all users
class GetUsers {
  GetUsers(this.repository);
  final UserRepository repository;

  /// Gets all users from the repository
  /// Returns a list of users or throws an exception if retrieval fails
  Future<List<User>> call() async {
    return repository.getUsers();
  }
}
