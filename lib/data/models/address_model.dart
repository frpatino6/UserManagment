import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/address.dart';

part 'address_model.g.dart';

/// Address model for data serialization
@JsonSerializable()
class AddressModel extends Address {
  AddressModel({
    required super.id,
    required super.country,
    required super.department,
    required super.municipality,
    required super.streetAddress,
    required super.createdAt,
    required super.updatedAt,
  });

  /// Creates an AddressModel from JSON
  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      _$AddressModelFromJson(json);

  /// Converts AddressModel to JSON
  Map<String, dynamic> toJson() => _$AddressModelToJson(this);

  /// Creates an AddressModel from an Address entity
  factory AddressModel.fromEntity(Address address) {
    return AddressModel(
      id: address.id,
      country: address.country,
      department: address.department,
      municipality: address.municipality,
      streetAddress: address.streetAddress,
      createdAt: address.createdAt,
      updatedAt: address.updatedAt,
    );
  }

  /// Converts AddressModel to Address entity
  Address toEntity() {
    return Address(
      id: id,
      country: country,
      department: department,
      municipality: municipality,
      streetAddress: streetAddress,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  /// Creates a copy of this address model with updated fields
  @override
  AddressModel copyWith({
    String? id,
    String? country,
    String? department,
    String? municipality,
    String? streetAddress,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return AddressModel(
      id: id ?? this.id,
      country: country ?? this.country,
      department: department ?? this.department,
      municipality: municipality ?? this.municipality,
      streetAddress: streetAddress ?? this.streetAddress,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
