import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';
import '../models/user_model.dart';

/// Implementation of UserRepository using SharedPreferences for local storage
class UserRepositoryImpl implements UserRepository {
  UserRepositoryImpl({
    required SharedPreferences prefs,
    Uuid? uuid,
  })  : _prefs = prefs,
        _uuid = uuid ?? const Uuid();
  static const String _usersKey = 'users';
  final SharedPreferences _prefs;
  final Uuid _uuid;

  @override
  Future<User> createUser(User user) async {
    try {
      // Generate unique ID
      final userWithId = user.copyWith(id: _uuid.v4());

      // Get existing users
      final users = await getUsers();

      // Add new user
      users.add(userWithId);

      // Save to storage
      await _saveUsers(users);

      return userWithId;
    } catch (e) {
      throw Exception('Failed to create user: $e');
    }
  }

  @override
  Future<List<User>> getUsers() async {
    try {
      final usersJson = _prefs.getString(_usersKey);
      if (usersJson == null || usersJson.isEmpty) {
        return [];
      }

      final List<dynamic> usersList = jsonDecode(usersJson);
      return usersList
          .map((userJson) => UserModel.fromJson(userJson).toEntity())
          .toList();
    } catch (e) {
      throw Exception('Failed to get users: $e');
    }
  }

  @override
  Future<User?> getUserById(String id) async {
    try {
      final users = await getUsers();
      return users.where((user) => user.id == id).firstOrNull;
    } catch (e) {
      throw Exception('Failed to get user by ID: $e');
    }
  }

  @override
  Future<User> updateUser(User user) async {
    try {
      final users = await getUsers();
      final index = users.indexWhere((u) => u.id == user.id);

      if (index == -1) {
        throw Exception('User not found');
      }

      // Update user
      users[index] = user;

      // Save to storage
      await _saveUsers(users);

      return user;
    } catch (e) {
      throw Exception('Failed to update user: $e');
    }
  }

  @override
  Future<bool> deleteUser(String id) async {
    try {
      final users = await getUsers();
      final index = users.indexWhere((user) => user.id == id);

      if (index == -1) {
        return false;
      }

      // Remove user
      users.removeAt(index);

      // Save to storage
      await _saveUsers(users);

      return true;
    } catch (e) {
      throw Exception('Failed to delete user: $e');
    }
  }

  /// Saves users list to SharedPreferences
  Future<void> _saveUsers(List<User> users) async {
    final usersJson =
        users.map((user) => UserModel.fromEntity(user).toJson()).toList();

    await _prefs.setString(_usersKey, jsonEncode(usersJson));
  }
}
