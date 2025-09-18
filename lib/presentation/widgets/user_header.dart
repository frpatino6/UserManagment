import 'package:flutter/material.dart';

import '../../domain/entities/user.dart';

/// Reusable widget for displaying user header information
/// Shows avatar, name, and age in a card format
class UserHeader extends StatelessWidget {
  const UserHeader({
    super.key,
    required this.user,
    this.avatarRadius = 40,
    this.showAge = true,
  });

  final User user;
  final double avatarRadius;
  final bool showAge;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            CircleAvatar(
              radius: avatarRadius,
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: Text(
                user.firstName[0].toUpperCase(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: avatarRadius * 0.8,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              user.fullName,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
              textAlign: TextAlign.center,
            ),
            if (showAge) ...[
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: Text(
                  '${user.age} years old',
                  style: TextStyle(
                    color: Colors.blue.shade700,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
