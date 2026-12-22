import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../l10n/app_localizations.dart';
import '../../../widgets/widgets.dart';
import '../splash_view_model.dart';

class SplashContent extends StatelessWidget {
  const SplashContent({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final splashViewModel = context.watch<SplashViewModel>();
    if (splashViewModel.hasError) {
      return ErrorState(
        title: strings.sessionLoadError,
        retryLabel: strings.retry,
        onRetry: splashViewModel.initialize,
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          strings.appTitle,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 24),
        const CircularProgressIndicator(),
      ],
    );
  }
}
