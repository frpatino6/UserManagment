import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_user_management/core/errors/exceptions.dart';
import 'package:flutter_user_management/domain/entities/user.dart';
import 'package:flutter_user_management/domain/repositories/user_repository.dart';
import 'package:flutter_user_management/domain/usecases/update_user.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'update_user_test.mocks.dart';

@GenerateMocks([UserRepository])
void main() {
  late UpdateUser updateUser;
  late MockUserRepository mockRepository;

  setUp(() {
    mockRepository = MockUserRepository();
    updateUser = UpdateUser(mockRepository);
  });

  group('UpdateUser', () {
    final testUser = User(
      id: 'test-id',
      firstName: 'John',
      lastName: 'Doe',
      dateOfBirth: DateTime(1990, 1, 1),
      addresses: [],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    test('should update a user successfully', () async {
      // Arrange
      when(mockRepository.updateUser(any)).thenAnswer((_) async => testUser);

      // Act
      final result = await updateUser(testUser);

      // Assert
      expect(result, equals(testUser));
      verify(mockRepository.updateUser(any)).called(1);
    });

    test('should throw ValidationException when user id is empty', () async {
      // Arrange
      final userWithEmptyId = testUser.copyWith(id: '');

      // Act & Assert
      expect(
        () => updateUser(userWithEmptyId),
        throwsA(isA<ValidationException>()),
      );
      verifyNever(mockRepository.updateUser(any));
    });

    test('should throw ValidationException when firstName is empty', () async {
      // Arrange
      final userWithEmptyFirstName = testUser.copyWith(firstName: '');

      // Act & Assert
      expect(
        () => updateUser(userWithEmptyFirstName),
        throwsA(isA<ValidationException>()),
      );
      verifyNever(mockRepository.updateUser(any));
    });

    test('should throw ValidationException when firstName is only whitespace',
        () async {
      // Arrange
      final userWithWhitespaceFirstName = testUser.copyWith(firstName: '   ');

      // Act & Assert
      expect(
        () => updateUser(userWithWhitespaceFirstName),
        throwsA(isA<ValidationException>()),
      );
      verifyNever(mockRepository.updateUser(any));
    });

    test('should throw ValidationException when lastName is empty', () async {
      // Arrange
      final userWithEmptyLastName = testUser.copyWith(lastName: '');

      // Act & Assert
      expect(
        () => updateUser(userWithEmptyLastName),
        throwsA(isA<ValidationException>()),
      );
      verifyNever(mockRepository.updateUser(any));
    });

    test('should throw ValidationException when lastName is only whitespace',
        () async {
      // Arrange
      final userWithWhitespaceLastName = testUser.copyWith(lastName: '   ');

      // Act & Assert
      expect(
        () => updateUser(userWithWhitespaceLastName),
        throwsA(isA<ValidationException>()),
      );
      verifyNever(mockRepository.updateUser(any));
    });

    test('should throw ValidationException when dateOfBirth is in the future',
        () async {
      // Arrange
      final futureDate = DateTime.now().add(const Duration(days: 1));
      final userWithFutureDate = testUser.copyWith(dateOfBirth: futureDate);

      // Act & Assert
      expect(
        () => updateUser(userWithFutureDate),
        throwsA(isA<ValidationException>()),
      );
      verifyNever(mockRepository.updateUser(any));
    });

    test('should update updatedAt timestamp', () async {
      // Arrange
      when(mockRepository.updateUser(any)).thenAnswer((_) async => testUser);

      // Act
      await updateUser(testUser);

      // Assert
      final capturedUser =
          verify(mockRepository.updateUser(captureAny)).captured.first as User;
      expect(capturedUser.updatedAt, isNot(equals(testUser.updatedAt)));
      expect(capturedUser.updatedAt.isAfter(testUser.updatedAt), isTrue);
    });
  });
}
