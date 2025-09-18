import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/user.dart';
import 'address_model.dart';

part 'user_model.g.dart';

/// User model for data serialization
@JsonSerializable()
class UserModel {
  UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.dateOfBirth,
    required this.addressModels,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Creates a UserModel from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  /// Creates a UserModel from a User entity
  factory UserModel.fromEntity(User user) {
    return UserModel(
      id: user.id,
      firstName: user.firstName,
      lastName: user.lastName,
      dateOfBirth: user.dateOfBirth,
      addressModels: user.addresses.map(AddressModel.fromEntity).toList(),
      createdAt: user.createdAt,
      updatedAt: user.updatedAt,
    );
  }
  final String id;
  final String firstName;
  final String lastName;
  final DateTime dateOfBirth;
  @JsonKey(name: 'addresses')
  final List<AddressModel> addressModels;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Converts UserModel to JSON
  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  /// Converts UserModel to User entity
  User toEntity() {
    return User(
      id: id,
      firstName: firstName,
      lastName: lastName,
      dateOfBirth: dateOfBirth,
      addresses: addressModels.map((e) => e.toEntity()).toList(),
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  /// Creates a copy of this user model with updated fields
  UserModel copyWith({
    String? id,
    String? firstName,
    String? lastName,
    DateTime? dateOfBirth,
    List<AddressModel>? addressModels,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      addressModels: addressModels ?? this.addressModels,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
