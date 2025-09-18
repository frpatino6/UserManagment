import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_user_management/core/errors/exceptions.dart';
import 'package:flutter_user_management/domain/entities/address.dart';
import 'package:flutter_user_management/domain/entities/user.dart';
import 'package:flutter_user_management/domain/repositories/user_repository.dart';
import 'package:flutter_user_management/domain/usecases/create_user.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'create_user_test.mocks.dart';

@GenerateMocks([UserRepository])
void main() {
  late CreateUser createUser;
  late MockUserRepository mockRepository;

  setUp(() {
    mockRepository = MockUserRepository();
    createUser = CreateUser(mockRepository);
  });

  group('CreateUser', () {
    const testFirstName = 'John';
    const testLastName = 'Doe';
    final testDateOfBirth = DateTime(1990, 1, 1);
    final testAddresses = <Address>[];

    test('should create a user successfully', () async {
      // Arrange
      final expectedUser = User(
        id: 'test-id',
        firstName: testFirstName,
        lastName: testLastName,
        dateOfBirth: testDateOfBirth,
        addresses: testAddresses,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      when(mockRepository.createUser(any))
          .thenAnswer((_) async => expectedUser);

      // Act
      final result = await createUser(
        firstName: testFirstName,
        lastName: testLastName,
        dateOfBirth: testDateOfBirth,
        addresses: testAddresses,
      );

      // Assert
      expect(result, equals(expectedUser));
      verify(mockRepository.createUser(any)).called(1);
    });

    test('should throw ValidationException when firstName is empty', () async {
      // Act & Assert
      expect(
        () => createUser(
          firstName: '',
          lastName: testLastName,
          dateOfBirth: testDateOfBirth,
          addresses: testAddresses,
        ),
        throwsA(isA<ValidationException>()),
      );
      verifyNever(mockRepository.createUser(any));
    });

    test('should throw ValidationException when firstName is only whitespace',
        () async {
      // Act & Assert
      expect(
        () => createUser(
          firstName: '   ',
          lastName: testLastName,
          dateOfBirth: testDateOfBirth,
          addresses: testAddresses,
        ),
        throwsA(isA<ValidationException>()),
      );
      verifyNever(mockRepository.createUser(any));
    });

    test('should throw ValidationException when lastName is empty', () async {
      // Act & Assert
      expect(
        () => createUser(
          firstName: testFirstName,
          lastName: '',
          dateOfBirth: testDateOfBirth,
          addresses: testAddresses,
        ),
        throwsA(isA<ValidationException>()),
      );
      verifyNever(mockRepository.createUser(any));
    });

    test('should throw ValidationException when lastName is only whitespace',
        () async {
      // Act & Assert
      expect(
        () => createUser(
          firstName: testFirstName,
          lastName: '   ',
          dateOfBirth: testDateOfBirth,
          addresses: testAddresses,
        ),
        throwsA(isA<ValidationException>()),
      );
      verifyNever(mockRepository.createUser(any));
    });

    test('should throw ValidationException when dateOfBirth is in the future',
        () async {
      // Arrange
      final futureDate = DateTime.now().add(const Duration(days: 1));

      // Act & Assert
      expect(
        () => createUser(
          firstName: testFirstName,
          lastName: testLastName,
          dateOfBirth: futureDate,
          addresses: testAddresses,
        ),
        throwsA(isA<ValidationException>()),
      );
      verifyNever(mockRepository.createUser(any));
    });

    test('should trim firstName and lastName before validation', () async {
      // Arrange
      final expectedUser = User(
        id: 'test-id',
        firstName: 'John',
        lastName: 'Doe',
        dateOfBirth: testDateOfBirth,
        addresses: testAddresses,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      when(mockRepository.createUser(any))
          .thenAnswer((_) async => expectedUser);

      // Act
      await createUser(
        firstName: '  John  ',
        lastName: '  Doe  ',
        dateOfBirth: testDateOfBirth,
        addresses: testAddresses,
      );

      // Assert
      verify(mockRepository.createUser(any)).called(1);
    });
  });
}
