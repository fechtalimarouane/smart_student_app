import 'package:flutter/material.dart';
import 'package:smart_student_app/pages/about_page.dart';
import 'package:smart_student_app/pages/chatbot_page.dart';
import 'package:smart_student_app/pages/posts_page.dart';
import 'package:smart_student_app/pages/profile_page.dart';
import 'package:smart_student_app/pages/settings_page.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Drawer(
      backgroundColor: theme.colorScheme.secondary,
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: theme.colorScheme.secondary,
                  backgroundImage: const AssetImage(
                    'assets/images/avatar.webp',
                  ),
                ),

                const SizedBox(width: 12),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Zakaria Damouh",
                      style: theme.textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "zakaria@student.ma",
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ],
            ),
          ),

          ListTile(
            leading: const Icon(Icons.person_outline),
            title: Text(
              "Profil",
              style: theme.textTheme.bodyMedium,
            ),
            onTap: () {
              Navigator.pop(context);

              Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfilePage())
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: Text(
              "Paramètres",
              style: theme.textTheme.bodyMedium,
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SettingsPage())
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.info_outline),
            title: Text(
              "À propos",
              style: theme.textTheme.bodyMedium,
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutPage())
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.chat_bubble_outline),
            title: Text(
              "Chatbot",
              style: theme.textTheme.bodyMedium,
            ),
            onTap: () {
              Navigator.pop(context);

              Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ChatbotPage())
              );
            },
          ),

          ListTile(
            leading: const Icon(Icons.cloud_download_outlined),
            title: Text(
              "API REST",
              style: theme.textTheme.bodyMedium,
            ),
            onTap: () {
              Navigator.pop(context);

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PostsPage(),
                ),
              );
            },
          ),

        ],
      ),
    );
  }
}
