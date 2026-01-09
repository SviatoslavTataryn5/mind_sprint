import 'package:flutter/material.dart';
import 'package:mind_sprint/core/utils/l10n_extensions.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(context.l10n.newKey),
      ),
    );
  }
}
