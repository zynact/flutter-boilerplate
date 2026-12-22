// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Zynact Template';

  @override
  String get welcomeTitle => 'Willkommen';

  @override
  String get welcomeDescription =>
      'Eine Flutter-Vorlage mit wiederverwendbaren Widgets und Navigation f?r authentifizierte Sitzungen.';

  @override
  String get openProtectedPage => 'Gesch?tzte Seite ?ffnen';

  @override
  String get authenticatedTitle => 'Sie sind angemeldet';

  @override
  String get authenticatedDescription =>
      'Diese Seite erfordert eine authentifizierte Sitzung.';

  @override
  String get signIn => 'Anmelden';

  @override
  String get signInRequired => 'Anmeldung erforderlich';

  @override
  String get authenticationSetup =>
      'Verbinden Sie Ihre Authentifizierungs-API, um die Anmeldung zu aktivieren.';

  @override
  String get backToExample => 'Zur?ck zum Beispiel';

  @override
  String get signOut => 'Abmelden';

  @override
  String get signOutConfirmation => 'M?chten Sie sich abmelden?';

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get sessionLoadError =>
      'Ihre Sitzung konnte nicht wiederhergestellt werden.';

  @override
  String get sessionSaveError =>
      'Ihre Sitzung konnte nicht aktualisiert werden.';

  @override
  String get phoneNumber => 'Telefonnummer';

  @override
  String digitLabel(int position, int total) {
    return 'Ziffer $position von $total';
  }
}
