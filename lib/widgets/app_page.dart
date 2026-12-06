import 'package:flutter/material.dart';

import 'package:login_app/widgets/auth_header.dart';

class AppPage extends StatelessWidget {
  const AppPage({
    super.key,
    required this.heading,
    required this.child,
    this.isLoginScreen = false,
  });

  final String heading;
  final Widget child;
  final bool isLoginScreen;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AuthHeader(isLoginScreen: isLoginScreen),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  heading,
                  style: Theme.of(context).textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                child,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
