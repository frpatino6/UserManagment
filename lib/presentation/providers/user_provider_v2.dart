import 'package:flutter/foundation.dart';

import '../../domain/entities/address.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/create_user.dart';
import '../../domain/usecases/delete_user.dart';
import '../../domain/usecases/get_users.dart';
import '../../domain/usecases/update_user.dart';

/// Main provider that combines state and business logic
class UserProviderV2 with ChangeNotifier {
  UserProviderV2({
    required CreateUser createUser,
    required GetUsers getUsers,
    required UpdateUser updateUser,
    required DeleteUser deleteUser,
  })  : _createUser = createUser,
        _getUsers = getUsers,
        _updateUser = updateUser,
        _deleteUser = deleteUser;

  final CreateUser _createUser;
  final GetUsers _getUsers;
  final UpdateUser _updateUser;
  final DeleteUser _deleteUser;

  // State management
  List<User> _users = [];
  bool _isLoading = false;
  String? _error;

  /// List of all users
  List<User> get users => List.unmodifiable(_users);

  /// Loading state
  bool get isLoading => _isLoading;

  /// Error message
  String? get error => _error;

  /// Number of users
  int get userCount => _users.length;

  /// Sets loading state
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  /// Sets error message
  void _setError(String? error) {
    _error = error;
    notifyListeners();
  }

  /// Clears error message
  void clearError() {
    _setError(null);
  }

  /// Loads all users
  Future<void> loadUsers() async {
    try {
      _setLoading(true);
      _setError(null);

      _users = await _getUsers();
      notifyListeners();
    } catch (e) {
      _setError('Failed to load users: $e');
    } finally {
      _setLoading(false);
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
      _setLoading(true);
      _setError(null);

      final newUser = await _createUser(
        firstName: firstName,
        lastName: lastName,
        dateOfBirth: dateOfBirth,
        addresses: addresses,
      );

      _users.add(newUser);
      notifyListeners();
      return true;
    } catch (e) {
      _setError('Failed to create user: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Updates an existing user
  Future<bool> updateUser(User user) async {
    try {
      _setLoading(true);
      _setError(null);

      final updatedUser = await _updateUser(user);

      final index = _users.indexWhere((u) => u.id == user.id);
      if (index != -1) {
        _users[index] = updatedUser;
        notifyListeners();
      }

      return true;
    } catch (e) {
      _setError('Failed to update user: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Deletes a user
  Future<bool> deleteUser(String userId) async {
    try {
      _setLoading(true);
      _setError(null);

      final success = await _deleteUser(userId);

      if (success) {
        _users.removeWhere((user) => user.id == userId);
        notifyListeners();
      }

      return success;
    } catch (e) {
      _setError('Failed to delete user: $e');
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// Gets a user by ID
  User? getUserById(String id) {
    try {
      return _users.firstWhere((user) => user.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Refreshes the users list
  Future<void> refresh() async {
    await loadUsers();
  }
}
