import 'package:flutter/material.dart';

import '../../widgets/widgets.dart';
import 'widgets/login_content.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: const PrimaryAppBar(titleText: 'Sign in'),
    body: const SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: LoginContent(),
        ),
      ),
    ),
  );
}
