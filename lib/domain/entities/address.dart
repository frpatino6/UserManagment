/// Address entity representing a physical address
class Address {
  const Address({
    required this.id,
    required this.country,
    required this.department,
    required this.municipality,
    required this.streetAddress,
    required this.createdAt,
    required this.updatedAt,
  });
  final String id;
  final String country;
  final String department;
  final String municipality;
  final String streetAddress;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Creates a copy of this address with updated fields
  Address copyWith({
    String? id,
    String? country,
    String? department,
    String? municipality,
    String? streetAddress,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Address(
      id: id ?? this.id,
      country: country ?? this.country,
      department: department ?? this.department,
      municipality: municipality ?? this.municipality,
      streetAddress: streetAddress ?? this.streetAddress,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  /// Gets the full address as a formatted string
  String get fullAddress {
    return '$streetAddress, $municipality, $department, $country';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Address &&
        other.id == id &&
        other.country == country &&
        other.department == department &&
        other.municipality == municipality &&
        other.streetAddress == streetAddress;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        country.hashCode ^
        department.hashCode ^
        municipality.hashCode ^
        streetAddress.hashCode;
  }

  @override
  String toString() {
    return 'Address(id: $id, country: $country, department: $department, municipality: $municipality, streetAddress: $streetAddress)';
  }
}
