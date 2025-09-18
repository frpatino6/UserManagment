import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_user_management/core/errors/exceptions.dart';
import 'package:flutter_user_management/domain/repositories/user_repository.dart';
import 'package:flutter_user_management/domain/usecases/delete_user.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'delete_user_test.mocks.dart';

@GenerateMocks([UserRepository])
void main() {
  late DeleteUser deleteUser;
  late MockUserRepository mockRepository;

  setUp(() {
    mockRepository = MockUserRepository();
    deleteUser = DeleteUser(mockRepository);
  });

  group('DeleteUser', () {
    const testUserId = 'test-user-id';

    test('should delete a user successfully', () async {
      // Arrange
      when(mockRepository.deleteUser(testUserId)).thenAnswer((_) async => true);

      // Act
      final result = await deleteUser(testUserId);

      // Assert
      expect(result, isTrue);
      verify(mockRepository.deleteUser(testUserId)).called(1);
    });

    test('should return false when user does not exist', () async {
      // Arrange
      when(mockRepository.deleteUser(testUserId))
          .thenAnswer((_) async => false);

      // Act
      final result = await deleteUser(testUserId);

      // Assert
      expect(result, isFalse);
      verify(mockRepository.deleteUser(testUserId)).called(1);
    });

    test('should throw ValidationException when userId is empty', () async {
      // Act & Assert
      expect(
        () => deleteUser(''),
        throwsA(isA<ValidationException>()),
      );
      verifyNever(mockRepository.deleteUser(any));
    });

    test('should propagate repository exceptions', () async {
      // Arrange
      when(mockRepository.deleteUser(testUserId))
          .thenThrow(Exception('Database error'));

      // Act & Assert
      expect(() => deleteUser(testUserId), throwsException);
      verify(mockRepository.deleteUser(testUserId)).called(1);
    });
  });
}
