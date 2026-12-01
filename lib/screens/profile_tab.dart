import 'package:flutter/material.dart';

import '../theme.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({
    super.key,
    required this.username,
    required this.favourites,
  });

  final String username;
  final Set<String> favourites;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Center(
          child: CircleAvatar(
            radius: 48,
            backgroundColor: AppColors.green,
            child: Text(
              // characters.first also works for emoji and accented letters
              username.characters.first.toUpperCase(),
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          username,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 32),
        Text(
          'My favourites (${favourites.length})',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        if (favourites.isEmpty)
          const Text(
            'Tap the heart on a restaurant to save it here.',
            style: TextStyle(color: AppColors.grey),
          )
        else
          for (final name in favourites)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.favorite, color: AppColors.red),
              title: Text(name),
            ),
      ],
    );
  }
}
