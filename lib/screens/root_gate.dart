import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:login_app/auth/auth_repository.dart';
import 'package:login_app/screens/home_page.dart';
import 'package:login_app/screens/login_page.dart';

class RootGate extends StatelessWidget {
  const RootGate({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthRepository>();

    if (!auth.isInitialized) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return auth.user == null ? const LoginPage() : const HomePage();
  }
}
