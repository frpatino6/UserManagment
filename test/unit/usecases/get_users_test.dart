import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_user_management/domain/entities/user.dart';
import 'package:flutter_user_management/domain/repositories/user_repository.dart';
import 'package:flutter_user_management/domain/usecases/get_users.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'get_users_test.mocks.dart';

@GenerateMocks([UserRepository])
void main() {
  late GetUsers getUsers;
  late MockUserRepository mockRepository;

  setUp(() {
    mockRepository = MockUserRepository();
    getUsers = GetUsers(mockRepository);
  });

  group('GetUsers', () {
    test('should return a list of users successfully', () async {
      // Arrange
      final testUsers = [
        User(
          id: '1',
          firstName: 'John',
          lastName: 'Doe',
          dateOfBirth: DateTime(1990, 1, 1),
          addresses: [],
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
        User(
          id: '2',
          firstName: 'Jane',
          lastName: 'Smith',
          dateOfBirth: DateTime(1985, 5, 15),
          addresses: [],
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        ),
      ];

      when(mockRepository.getUsers()).thenAnswer((_) async => testUsers);

      // Act
      final result = await getUsers();

      // Assert
      expect(result, equals(testUsers));
      expect(result.length, equals(2));
      verify(mockRepository.getUsers()).called(1);
    });

    test('should return empty list when no users exist', () async {
      // Arrange
      when(mockRepository.getUsers()).thenAnswer((_) async => <User>[]);

      // Act
      final result = await getUsers();

      // Assert
      expect(result, isEmpty);
      verify(mockRepository.getUsers()).called(1);
    });

    test('should propagate repository exceptions', () async {
      // Arrange
      when(mockRepository.getUsers()).thenThrow(Exception('Database error'));

      // Act & Assert
      expect(() => getUsers(), throwsException);
      verify(mockRepository.getUsers()).called(1);
    });
  });
}
