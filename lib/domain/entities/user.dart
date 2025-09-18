import 'address.dart';

/// User entity representing a user in the system
class User {
  const User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.dateOfBirth,
    required this.addresses,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String firstName;
  final String lastName;
  final DateTime dateOfBirth;
  final List<Address> addresses;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Creates a copy of this user with updated fields
  User copyWith({
    String? id,
    String? firstName,
    String? lastName,
    DateTime? dateOfBirth,
    List<Address>? addresses,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      addresses: addresses ?? this.addresses,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  /// Gets the full name of the user
  String get fullName => '$firstName $lastName';

  /// Gets the age of the user
  int get age {
    final now = DateTime.now();
    int age = now.year - dateOfBirth.year;

    if (now.month < dateOfBirth.month ||
        (now.month == dateOfBirth.month && now.day < dateOfBirth.day)) {
      age--;
    }

    return age;
  }

  /// Gets the primary address (first address in the list)
  Address? get primaryAddress {
    return addresses.isNotEmpty ? addresses.first : null;
  }

  /// Checks if the user has any addresses
  bool get hasAddresses => addresses.isNotEmpty;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is User &&
        other.id == id &&
        other.firstName == firstName &&
        other.lastName == lastName &&
        other.dateOfBirth == dateOfBirth;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        firstName.hashCode ^
        lastName.hashCode ^
        dateOfBirth.hashCode;
  }

  @override
  String toString() {
    return 'User(id: $id, firstName: $firstName, lastName: $lastName, dateOfBirth: $dateOfBirth, addressesCount: ${addresses.length})';
  }
}
