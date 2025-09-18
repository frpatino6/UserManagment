import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/di/service_locator.dart';
import 'data/services/storage_service.dart';
import 'domain/usecases/create_user.dart';
import 'domain/usecases/delete_user.dart';
import 'domain/usecases/get_users.dart';
import 'domain/usecases/update_user.dart';
import 'presentation/providers/user_provider.dart';
import 'presentation/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize storage service
  await StorageService.init();

  runApp(const UserManagementApp());
}

class UserManagementApp extends StatelessWidget {
  const UserManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    final serviceLocator = ServiceLocator();

    return MultiProvider(
      providers: [
        // Use cases providers using service locator
        Provider<CreateUser>(
          create: (_) => serviceLocator.createUser,
        ),
        Provider<GetUsers>(
          create: (_) => serviceLocator.getUsers,
        ),
        Provider<UpdateUser>(
          create: (_) => serviceLocator.updateUser,
        ),
        Provider<DeleteUser>(
          create: (_) => serviceLocator.deleteUser,
        ),

        // User provider
        ChangeNotifierProxyProvider4<CreateUser, GetUsers, UpdateUser,
            DeleteUser, UserProvider>(
          create: (context) => UserProvider(
            createUser: context.read<CreateUser>(),
            getUsers: context.read<GetUsers>(),
            updateUser: context.read<UpdateUser>(),
            deleteUser: context.read<DeleteUser>(),
          ),
          update:
              (_, createUser, getUsers, updateUser, deleteUser, userProvider) {
            return userProvider ??
                UserProvider(
                  createUser: createUser,
                  getUsers: getUsers,
                  updateUser: updateUser,
                  deleteUser: deleteUser,
                );
          },
        ),
      ],
      child: MaterialApp(
        title: 'User Management',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            centerTitle: true,
            elevation: 2,
          ),
          cardTheme: CardThemeData(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
