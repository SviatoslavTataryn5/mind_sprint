import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mind_sprint/config/routes/app_routes.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.goNamed(AppRoutes.homeName),
          child: Text('Go to Main'),
        ),
      ),
    );
  }
}
