import 'package:flutter/material.dart';

import 'widgets/splash_content.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(
    body: SafeArea(
      child: Center(
        child: Padding(padding: EdgeInsets.all(24), child: SplashContent()),
      ),
    ),
  );
}
