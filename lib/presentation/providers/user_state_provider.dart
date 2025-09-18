import 'package:flutter/foundation.dart';

import '../../domain/entities/user.dart';

/// Provider for managing user state (UI state only)
class UserStateProvider with ChangeNotifier {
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
  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  /// Sets error message
  void setError(String? error) {
    _error = error;
    notifyListeners();
  }

  /// Clears error message
  void clearError() {
    _setError(null);
  }

  /// Sets users list
  void setUsers(List<User> users) {
    _users = List.from(users);
    notifyListeners();
  }

  /// Adds a user to the list
  void addUser(User user) {
    _users.add(user);
    notifyListeners();
  }

  /// Updates a user in the list
  void updateUser(User user) {
    final index = _users.indexWhere((u) => u.id == user.id);
    if (index != -1) {
      _users[index] = user;
      notifyListeners();
    }
  }

  /// Removes a user from the list
  void removeUser(String userId) {
    _users.removeWhere((user) => user.id == userId);
    notifyListeners();
  }

  /// Gets a user by ID
  User? getUserById(String id) {
    try {
      return _users.firstWhere((user) => user.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Private method to set error
  void _setError(String? error) {
    _error = error;
    notifyListeners();
  }
}
