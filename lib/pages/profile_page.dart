import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil"),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Profile image
            CircleAvatar(
              radius: 50,
              backgroundColor: theme.colorScheme.secondary,
              backgroundImage: const AssetImage(
                'assets/images/avatar.webp',
              ),
            ),

            const SizedBox(height: 16),

            // Student name
            Text(
              "Zakaria Damouh",
              style: theme.textTheme.titleLarge,
            ),

            const SizedBox(height: 8),

            // Email
            Text(
              "zakaria.damouh@email.com",
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}
