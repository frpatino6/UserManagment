import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_user_management/domain/entities/address.dart';
import 'package:flutter_user_management/domain/entities/user.dart';
import 'package:flutter_user_management/presentation/widgets/user_card.dart';

void main() {
  group('UserCard Widget Tests', () {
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
          Address(
            id: '2',
            country: 'Colombia',
            department: 'Cundinamarca',
            municipality: 'Bogotá',
            streetAddress: 'Carrera 7 # 32-16',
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
      // Arrange
      bool onTapCalled = false;
      bool onEditCalled = false;
      bool onDeleteCalled = false;

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: UserCard(
              user: testUser,
              onTap: () => onTapCalled = true,
              onEdit: () => onEditCalled = true,
              onDelete: () => onDeleteCalled = true,
            ),
          ),
        ),
      );

      // Assert
      expect(find.text('John Doe'), findsOneWidget);
      expect(find.text('Jan 01, 1990'), findsOneWidget);
      expect(find.text('2 addresses'), findsOneWidget);
      expect(find.byType(CircleAvatar), findsOneWidget);
      expect(find.text('J'), findsOneWidget); // Avatar initial
    });

    testWidgets('should call onTap when card is tapped',
        (WidgetTester tester) async {
      // Arrange
      bool onTapCalled = false;

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: UserCard(
              user: testUser,
              onTap: () => onTapCalled = true,
              onEdit: () {},
              onDelete: () {},
            ),
          ),
        ),
      );

      await tester.tap(find.byType(Card));
      await tester.pump();

      // Assert
      expect(onTapCalled, isTrue);
    });

    testWidgets('should show popup menu when menu button is tapped',
        (WidgetTester tester) async {
      // Arrange
      bool onEditCalled = false;
      bool onDeleteCalled = false;

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: UserCard(
              user: testUser,
              onTap: () {},
              onEdit: () => onEditCalled = true,
              onDelete: () => onDeleteCalled = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(PopupMenuButton<String>));
      await tester.pumpAndSettle();

      // Assert
      expect(find.text('Edit'), findsOneWidget);
      expect(find.text('Delete'), findsOneWidget);
    });

    testWidgets('should call onEdit when edit menu item is selected',
        (WidgetTester tester) async {
      // Arrange
      bool onEditCalled = false;

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: UserCard(
              user: testUser,
              onTap: () {},
              onEdit: () => onEditCalled = true,
              onDelete: () {},
            ),
          ),
        ),
      );

      await tester.tap(find.byType(PopupMenuButton<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Edit'));
      await tester.pump();

      // Assert
      expect(onEditCalled, isTrue);
    });

    testWidgets('should call onDelete when delete menu item is selected',
        (WidgetTester tester) async {
      // Arrange
      bool onDeleteCalled = false;

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: UserCard(
              user: testUser,
              onTap: () {},
              onEdit: () {},
              onDelete: () => onDeleteCalled = true,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(PopupMenuButton<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pump();

      // Assert
      expect(onDeleteCalled, isTrue);
    });

    testWidgets('should display correct address count for single address',
        (WidgetTester tester) async {
      // Arrange
      final userWithSingleAddress = testUser.copyWith(
        addresses: [testUser.addresses.first],
      );

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: UserCard(
              user: userWithSingleAddress,
              onTap: () {},
              onEdit: () {},
              onDelete: () {},
            ),
          ),
        ),
      );

      // Assert
      expect(find.text('1 address'), findsOneWidget);
    });

    testWidgets('should display correct address count for multiple addresses',
        (WidgetTester tester) async {
      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: UserCard(
              user: testUser,
              onTap: () {},
              onEdit: () {},
              onDelete: () {},
            ),
          ),
        ),
      );

      // Assert
      expect(find.text('2 addresses'), findsOneWidget);
    });

    testWidgets('should display correct address count for no addresses',
        (WidgetTester tester) async {
      // Arrange
      final userWithNoAddresses = testUser.copyWith(addresses: []);

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: UserCard(
              user: userWithNoAddresses,
              onTap: () {},
              onEdit: () {},
              onDelete: () {},
            ),
          ),
        ),
      );

      // Assert
      expect(find.text('0 addresses'), findsOneWidget);
    });
  });
}
