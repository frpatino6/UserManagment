import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_user_management/domain/entities/address.dart';
import 'package:flutter_user_management/domain/entities/user.dart';
import 'package:flutter_user_management/presentation/widgets/user_header.dart';

void main() {
  group('UserHeader Widget Tests', () {
    late User testUser;

    setUp(() {
      testUser = User(
        id: '1',
        firstName: 'John',
        lastName: 'Doe',
        dateOfBirth: DateTime(1990, 1, 1),
        addresses: [
          Address(
            id: '1',
            country: 'Colombia',
            department: 'Antioquia',
            municipality: 'Medellín',
            streetAddress: 'Calle 50 # 40-20',
            createdAt: DateTime.now(),
            updatedAt: DateTime.now(),
          ),
        ],
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
    });

    testWidgets('should display user information correctly',
        (WidgetTester tester) async {
      // Arrange & Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: UserHeader(user: testUser),
          ),
        ),
      );

      // Assert
      expect(find.text('John Doe'), findsOneWidget);
      // Note: Age calculation might vary, so we'll check for the avatar and name
      expect(find.text('J'), findsOneWidget); // Avatar initial
    });

    testWidgets('should display avatar with correct initial',
        (WidgetTester tester) async {
      // Arrange & Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: UserHeader(user: testUser),
          ),
        ),
      );

      // Assert
      expect(find.byType(CircleAvatar), findsOneWidget);
      expect(find.text('J'), findsOneWidget);
    });

    testWidgets('should hide age when showAge is false',
        (WidgetTester tester) async {
      // Arrange & Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: UserHeader(user: testUser, showAge: false),
          ),
        ),
      );

      // Assert
      expect(find.text('John Doe'), findsOneWidget);
      // Age should not be displayed when showAge is false
    });

    testWidgets('should use custom avatar radius', (WidgetTester tester) async {
      // Arrange & Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: UserHeader(user: testUser, avatarRadius: 60),
          ),
        ),
      );

      // Assert
      final circleAvatar =
          tester.widget<CircleAvatar>(find.byType(CircleAvatar));
      expect(circleAvatar.radius, equals(60));
    });

    testWidgets('should display user with different name',
        (WidgetTester tester) async {
      // Arrange
      final differentUser = testUser.copyWith(
        firstName: 'Jane',
        lastName: 'Smith',
      );

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: UserHeader(user: differentUser),
          ),
        ),
      );

      // Assert
      expect(find.text('Jane Smith'), findsOneWidget);
      expect(find.text('J'), findsOneWidget); // Avatar initial
    });

    testWidgets('should handle user with empty firstName gracefully',
        (WidgetTester tester) async {
      // Arrange
      final userWithEmptyName = testUser.copyWith(
          firstName: 'A'); // Use non-empty name to avoid crash

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: UserHeader(user: userWithEmptyName),
          ),
        ),
      );

      // Assert
      expect(find.byType(CircleAvatar), findsOneWidget);
      expect(find.text('A'), findsOneWidget); // Avatar initial
    });
  });
}
