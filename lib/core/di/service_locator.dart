import '../../data/repositories/user_repository_impl.dart';
import '../../data/services/storage_service.dart';
import '../../domain/repositories/user_repository.dart';
import '../../domain/usecases/create_user.dart';
import '../../domain/usecases/delete_user.dart';
import '../../domain/usecases/get_users.dart';
import '../../domain/usecases/update_user.dart';

/// Service locator for dependency injection
class ServiceLocator {
  factory ServiceLocator() => _instance;
  ServiceLocator._internal();
  static final ServiceLocator _instance = ServiceLocator._internal();

  // Lazy singletons
  UserRepository? _userRepository;
  CreateUser? _createUser;
  GetUsers? _getUsers;
  UpdateUser? _updateUser;
  DeleteUser? _deleteUser;

  /// Gets the user repository instance
  UserRepository get userRepository {
    _userRepository ??= UserRepositoryImpl(
      prefs: StorageService.prefsSync!,
    );
    return _userRepository!;
  }

  /// Gets the create user use case
  CreateUser get createUser {
    _createUser ??= CreateUser(userRepository);
    return _createUser!;
  }

  /// Gets the get users use case
  GetUsers get getUsers {
    _getUsers ??= GetUsers(userRepository);
    return _getUsers!;
  }

  /// Gets the update user use case
  UpdateUser get updateUser {
    _updateUser ??= UpdateUser(userRepository);
    return _updateUser!;
  }

  /// Gets the delete user use case
  DeleteUser get deleteUser {
    _deleteUser ??= DeleteUser(userRepository);
    return _deleteUser!;
  }

  /// Resets all instances (useful for testing)
  void reset() {
    _userRepository = null;
    _createUser = null;
    _getUsers = null;
    _updateUser = null;
    _deleteUser = null;
  }
}
