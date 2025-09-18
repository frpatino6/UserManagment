import 'package:flutter/foundation.dart';

import '../../domain/entities/address.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/create_user.dart';
import '../../domain/usecases/delete_user.dart';
import '../../domain/usecases/get_users.dart';
import '../../domain/usecases/update_user.dart';
import 'user_state_provider.dart';

/// Provider for managing user business logic
class UserBusinessProvider with ChangeNotifier {
  UserBusinessProvider({
    required CreateUser createUser,
    required GetUsers getUsers,
    required UpdateUser updateUser,
    required DeleteUser deleteUser,
    required UserStateProvider stateProvider,
  })  : _createUser = createUser,
        _getUsers = getUsers,
        _updateUser = updateUser,
        _deleteUser = deleteUser,
        _stateProvider = stateProvider;

  final CreateUser _createUser;
  final GetUsers _getUsers;
  final UpdateUser _updateUser;
  final DeleteUser _deleteUser;
  final UserStateProvider _stateProvider;

  /// Loads all users
  Future<void> loadUsers() async {
    try {
      _stateProvider.setLoading(true);
      _stateProvider.clearError();

      final users = await _getUsers();
      _stateProvider.setUsers(users);
    } catch (e) {
      _stateProvider.setError('Failed to load users: $e');
    } finally {
      _stateProvider.setLoading(false);
    }
  }

  /// Creates a new user
  Future<bool> createUser({
    required String firstName,
    required String lastName,
    required DateTime dateOfBirth,
    List<Address> addresses = const [],
  }) async {
    try {
      _stateProvider.setLoading(true);
      _stateProvider.clearError();

      final newUser = await _createUser(
        firstName: firstName,
        lastName: lastName,
        dateOfBirth: dateOfBirth,
        addresses: addresses,
      );

      _stateProvider.addUser(newUser);
      return true;
    } catch (e) {
      _stateProvider.setError('Failed to create user: $e');
      return false;
    } finally {
      _stateProvider.setLoading(false);
    }
  }

  /// Updates an existing user
  Future<bool> updateUser(User user) async {
    try {
      _stateProvider.setLoading(true);
      _stateProvider.clearError();

      final updatedUser = await _updateUser(user);
      _stateProvider.updateUser(updatedUser);
      return true;
    } catch (e) {
      _stateProvider.setError('Failed to update user: $e');
      return false;
    } finally {
      _stateProvider.setLoading(false);
    }
  }

  /// Deletes a user
  Future<bool> deleteUser(String userId) async {
    try {
      _stateProvider.setLoading(true);
      _stateProvider.clearError();

      final success = await _deleteUser(userId);
      if (success) {
        _stateProvider.removeUser(userId);
      }
      return success;
    } catch (e) {
      _stateProvider.setError('Failed to delete user: $e');
      return false;
    } finally {
      _stateProvider.setLoading(false);
    }
  }

  /// Refreshes the users list
  Future<void> refresh() async {
    await loadUsers();
  }
}
