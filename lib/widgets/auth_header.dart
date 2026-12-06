import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:login_app/auth/auth_repository.dart';

class AuthHeader extends StatelessWidget implements PreferredSizeWidget {
  const AuthHeader({super.key, this.isLoginScreen = false});

  final bool isLoginScreen;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final signedIn = context.watch<AuthRepository>().user != null;
    final primary = Theme.of(context).colorScheme.primary;

    return AppBar(
      title: const Text('Login App'),
      actions: [
        TextButton(
          onPressed: signedIn || isLoginScreen
              ? null
              : () => Navigator.of(context).popUntil((route) => route.isFirst),
          style: isLoginScreen
              ? TextButton.styleFrom(disabledForegroundColor: primary)
              : null,
          child: Text(
            'Sign in',
            style: isLoginScreen
                ? const TextStyle(
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.underline,
                  )
                : null,
          ),
        ),
        TextButton(
          onPressed: signedIn ? () => _signOut(context) : null,
          child: const Text('Sign out'),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Future<void> _signOut(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    await context.read<AuthRepository>().signOut();
    messenger.showSnackBar(
      const SnackBar(content: Text('You have been signed out.')),
    );
  }
}
