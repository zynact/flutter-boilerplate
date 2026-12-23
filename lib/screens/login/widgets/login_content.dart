import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../widgets/widgets.dart';

class LoginContent extends StatelessWidget {
  const LoginContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: EmptyState(
        icon: Icons.lock_outline,
        title: 'Sign-in required',
        message: 'Connect your authentication API to enable sign-in.',
        actionLabel: 'Back to example',
        onAction: () => context.go(AppRouter.example),
      ),
    );
  }
}
