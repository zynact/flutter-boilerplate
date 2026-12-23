import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/router/app_router.dart';
import '../../../providers/data_provider.dart';
import '../../../widgets/widgets.dart';
import '../home_view_model.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final isAuthenticated = context.select<DataProvider, bool>(
      (dataProvider) => dataProvider.isAuthenticated,
    );
    final homeViewModel = context.watch<HomeViewModel>();

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isAuthenticated ? 'You are signed in' : 'Welcome',
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            isAuthenticated
                ? 'This page requires an authenticated session.'
                : 'A Flutter starter with reusable widgets and authentication-ready navigation.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            label: isAuthenticated ? 'Sign out' : 'Open protected page',
            isLoading: homeViewModel.isSigningOut,
            onPressed: isAuthenticated
                ? () async {
                    final confirmed = await AppDialog.confirm(
                      context: context,
                      title: 'Sign out',
                      message: 'Do you want to sign out?',
                      confirmLabel: 'Sign out',
                    );
                    if (!confirmed || !context.mounted) return;
                    try {
                      await homeViewModel.signOut();
                    } catch (_) {
                      if (context.mounted) {
                        AppSnackbar.show(
                          context,
                          'Unable to update your session.',
                          isError: true,
                        );
                      }
                    }
                  }
                : () => context.go(AppRouter.home),
          ),
        ],
      ),
    );
  }
}
