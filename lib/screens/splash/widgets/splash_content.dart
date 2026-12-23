import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../widgets/widgets.dart';
import '../splash_view_model.dart';

class SplashContent extends StatelessWidget {
  const SplashContent({super.key});

  @override
  Widget build(BuildContext context) {
    final splashViewModel = context.watch<SplashViewModel>();
    if (splashViewModel.hasError) {
      return ErrorState(
        title: 'Unable to restore your session.',
        retryLabel: 'Retry',
        onRetry: splashViewModel.initialize,
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'Zynact Template',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 24),
        const CircularProgressIndicator(),
      ],
    );
  }
}
