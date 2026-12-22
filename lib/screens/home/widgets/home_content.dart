import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../core/router/app_router.dart';
import '../../../l10n/app_localizations.dart';
import '../../../providers/data_provider.dart';
import '../../../widgets/widgets.dart';
import '../home_view_model.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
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
            isAuthenticated ? strings.authenticatedTitle : strings.welcomeTitle,
            style: Theme.of(context).textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            isAuthenticated
                ? strings.authenticatedDescription
                : strings.welcomeDescription,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            label: isAuthenticated
                ? strings.signOut
                : strings.openProtectedPage,
            isLoading: homeViewModel.isSigningOut,
            onPressed: isAuthenticated
                ? () async {
                    final confirmed = await AppDialog.confirm(
                      context: context,
                      title: strings.signOut,
                      message: strings.signOutConfirmation,
                      confirmLabel: strings.signOut,
                    );
                    if (!confirmed || !context.mounted) return;
                    try {
                      await homeViewModel.signOut();
                    } catch (_) {
                      if (context.mounted) {
                        AppSnackbar.show(
                          context,
                          strings.sessionSaveError,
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
