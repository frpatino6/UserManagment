import '../constants/app_constants.dart';

/// Utility class for form validations
class Validators {
  /// Validates if a string is not empty
  static String? required(String? value, {String? fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? 'Este campo'} es requerido';
    }
    return null;
  }

  /// Validates name fields (first name, last name)
  static String? validateName(String? value, {String? fieldName}) {
    final requiredError = required(value, fieldName: fieldName);
    if (requiredError != null) return requiredError;

    final trimmedValue = value!.trim();
    
    if (trimmedValue.length < AppConstants.minNameLength) {
      return '${fieldName ?? 'El nombre'} debe tener al menos ${AppConstants.minNameLength} caracteres';
    }
    
    if (trimmedValue.length > AppConstants.maxNameLength) {
      return '${fieldName ?? 'El nombre'} no puede tener más de ${AppConstants.maxNameLength} caracteres';
    }
    
    // Check if contains only letters and spaces
    if (!RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]+$').hasMatch(trimmedValue)) {
      return '${fieldName ?? 'El nombre'} solo puede contener letras y espacios';
    }
    
    return null;
  }

  /// Validates date of birth
  static String? validateDateOfBirth(DateTime? value) {
    if (value == null) {
      return 'La fecha de nacimiento es requerida';
    }

    final now = DateTime.now();
    final age = now.year - value.year;
    
    if (value.isAfter(now)) {
      return 'La fecha de nacimiento no puede ser futura';
    }
    
    if (age < AppConstants.minAge) {
      return 'La edad debe ser mayor a ${AppConstants.minAge} años';
    }
    
    if (age > AppConstants.maxAge) {
      return 'La edad no puede ser mayor a ${AppConstants.maxAge} años';
    }
    
    return null;
  }

  /// Validates address fields
  static String? validateAddress(String? value, {String? fieldName}) {
    final requiredError = required(value, fieldName: fieldName);
    if (requiredError != null) return requiredError;

    final trimmedValue = value!.trim();
    
    if (trimmedValue.length < AppConstants.minAddressLength) {
      return '${fieldName ?? 'La dirección'} debe tener al menos ${AppConstants.minAddressLength} caracteres';
    }
    
    if (trimmedValue.length > AppConstants.maxAddressLength) {
      return '${fieldName ?? 'La dirección'} no puede tener más de ${AppConstants.maxAddressLength} caracteres';
    }
    
    return null;
  }

  /// Validates country selection
  static String? validateCountry(String? value) {
    return required(value, fieldName: 'El país');
  }

  /// Validates department selection
  static String? validateDepartment(String? value) {
    return required(value, fieldName: 'El departamento');
  }

  /// Validates municipality selection
  static String? validateMunicipality(String? value) {
    return required(value, fieldName: 'El municipio');
  }
}
