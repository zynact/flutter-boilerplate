// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Zynact Template';

  @override
  String get welcomeTitle => 'Welcome';

  @override
  String get welcomeDescription =>
      'A Flutter starter with reusable widgets and authentication-ready navigation.';

  @override
  String get openProtectedPage => 'Open protected page';

  @override
  String get authenticatedTitle => 'You are signed in';

  @override
  String get authenticatedDescription =>
      'This page requires an authenticated session.';

  @override
  String get signIn => 'Sign in';

  @override
  String get signInRequired => 'Sign-in required';

  @override
  String get authenticationSetup =>
      'Connect your authentication API to enable sign-in.';

  @override
  String get backToExample => 'Back to example';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutConfirmation => 'Do you want to sign out?';

  @override
  String get retry => 'Retry';

  @override
  String get sessionLoadError => 'Unable to restore your session.';

  @override
  String get sessionSaveError => 'Unable to update your session.';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String digitLabel(int position, int total) {
    return 'Digit $position of $total';
  }
}
