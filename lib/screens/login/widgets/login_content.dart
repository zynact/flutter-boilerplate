import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/app_router.dart';
import '../../../l10n/app_localizations.dart';
import '../../../widgets/widgets.dart';

class LoginContent extends StatelessWidget {
  const LoginContent({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: EmptyState(
        icon: Icons.lock_outline,
        title: strings.signInRequired,
        message: strings.authenticationSetup,
        actionLabel: strings.backToExample,
        onAction: () => context.go(AppRouter.example),
      ),
    );
  }
}
