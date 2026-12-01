import 'package:flutter/material.dart';

import '../screens/login_screen.dart';

// Asks the user to confirm. "No" only closes the dialog.
// "Yes" goes to Login and removes every earlier screen.
Future<void> confirmSignOut(BuildContext context) async {
  final shouldSignOut = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        title: const Text('Sign out?'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('No'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Yes'),
          ),
        ],
      );
    },
  );

  // The result is null if the user taps outside the dialog (treated as No).
  // context.mounted checks the screen still exists after the await.
  if (shouldSignOut != true || !context.mounted) return;

  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (context) => const LoginScreen()),
    (route) => false, // false for every route = remove them all
  );
}
