import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("À propos"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Smart Student Assistant",
                style: theme.textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 16),

              Text(
                "Cette application mobile a été conçue pour aider les étudiants "
                    "à mieux organiser et accompagner leur parcours académique "
                    "grâce à des fonctionnalités simples et intelligentes.",
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 12),

              Text(
                "Elle s’inscrit dans un contexte pédagogique visant à "
                    "mettre en pratique les concepts fondamentaux du "
                    "développement mobile avec Flutter.",
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
