# Zynact Flutter Template

A reusable Android and iOS Flutter starter with Material 3, Provider, GoRouter, Dio, secure session storage, and English/German localization. The default Dart package is `zynact_flutter_template` and the native application ID is `com.zynact.template`.

## Create an application

1. Create a new repository from this template (or copy the project into a new directory and initialize Git).
2. Set `name` and `description` in `pubspec.yaml`. Update any `package:zynact_flutter_template/` imports to your new package name.
3. Update the Android `namespace` and `applicationId` in `android/app/build.gradle.kts`. Move `MainActivity.kt` to the corresponding package directory and update its package declaration.
4. Set your iOS Runner bundle identifier for Debug, Profile, and Release in Xcode or `ios/Runner.xcodeproj/project.pbxproj`. Update the RunnerTests identifier with the new ID plus `.RunnerTests`.
5. Change the Android label in `android/app/src/main/AndroidManifest.xml`, iOS display and bundle names in `ios/Runner/Info.plist`, and the app title in every ARB file. Replace the default launcher icons when you have your own assets.
6. Configure platform signing for your application before distributing a release.

## Setup

Use a Flutter SDK with Dart 3.12.2 or later compatible with the dependencies in `pubspec.yaml`.

The template uses Flutter's SDK localization package. If it is not already declared directly in `pubspec.yaml`, run:

```sh
flutter pub add flutter_localizations --sdk=flutter
```

Resolve the existing dependencies and generate localization code:

```sh
flutter pub get
flutter gen-l10n
flutter run --dart-define-from-file=.environment/development.json
```

The public example is usable without a backend. Selecting **Open protected page** demonstrates the authentication guard by navigating to the sign-in integration screen unless an authenticated session has been restored. Connect your own real sign-in flow before using authenticated features.

## Environment

Set `API_URL` in `.environment/development.json` to the base URL of your backend. Add other environment JSON files as needed and pass the appropriate file to `--dart-define-from-file`. You can also supply `--dart-define=API_URL=<your-backend-url>`.

`Environment` exposes build-time settings and `ApiConstants` centralizes networking settings. Use HTTPS for deployed backends. Keep confidential values out of Dart defines and environment files because build-time values are included in the application.

## Architecture

| Directory | Responsibility |
| --- | --- |
| `lib/api/` | Backend endpoint methods and response parsing through `ApiManager` |
| `lib/common/` | Shared types, storage keys and globals |
| `lib/config/` | Build-time environment and networking constants |
| `lib/core/errors/` | Application exceptions |
| `lib/core/network/` | Dio client and interceptors |
| `lib/core/router/` | GoRouter routes and authentication redirects |
| `lib/core/theme/` | Light and dark Material 3 colors, typography and component styles |
| `lib/l10n/` | ARB localization resources and generated localizations |
| `lib/models/` | Data models |
| `lib/providers/` | App-wide state and session management |
| `lib/screens/` | Screens, page-scoped ViewModels and screen-specific widgets |
| `lib/utils/`, `lib/widgets/` | Shared utilities and reusable UI |

Register app-wide providers in the root `MultiProvider` in `main.dart`. Register page-specific ViewModels in their GoRouter route builders. Keep screen files focused on composition and state binding, and keep HTTP requests and parsing in the API layer.

### Networking and authentication

- Create an `ApiManager(DioClient(dataProvider: dataProvider))` for authenticated API methods. The authorization interceptor attaches a bearer token only to the configured backend origin. Authenticated requests do not automatically follow redirects.
- Create an `ApiManager(DioClient())` for public or refresh endpoints. Use `Options(extra: {AuthInterceptor.skipAuth: true})` for an unauthenticated request on an authenticated client.
- Add your endpoint methods to `ApiManager` using its `client`. Parse responses with your backend's real contract and return typed models. Dio errors carry an `AppException` in `DioException.error`; check the exception type and code to decide how to present actionable, localized errors.
- After your real authentication method succeeds, call `dataProvider.startSession((accessToken: accessToken, refreshToken: refreshToken))`. Pass `null` for the refresh token where the backend does not issue one.
- Configure the optional `refreshSession` callback on `DataProvider` in `main.dart`. It takes the stored refresh token, invokes your real refresh API using an unauthenticated Dio client, and returns `SessionTokens` with the new access and refresh tokens. Preserve the old refresh token in the returned record if your backend does not rotate it. Throw `AuthException` for an invalid or revoked refresh session; propagate transient failures so the session stays intact.
- Concurrent 401 responses share a refresh operation, and eligible requests retry once. Stream and multipart requests require explicit resubmission by the caller. Session invalidation and sign-out use the existing secure storage. Android auto backup is disabled for storage compatibility, and the iOS Runner includes the secure storage Keychain entitlement.
- The router restores session state before navigation. The public example and login routes are available without a session; `AppRouter.home` is guarded. Replace the login content with your real login UI and extend the redirect logic when adding protected routes.
- Debug logs include HTTP method, status code and error category. Headers, tokens, URLs, query parameters, request bodies and response bodies are omitted.

## Theme and localization

`AppTheme.light` and `AppTheme.dark` are generated from the same seed color, with the system brightness selecting the active theme. Use `Theme.of(context).colorScheme` and `Theme.of(context).textTheme` in screen and widget code.

English and German examples are under `lib/l10n/app_en.arb` and `lib/l10n/app_de.arb`. Add new message keys in the English template and translations in the other ARB files. Add another language with an `app_<locale>.arb` file, run `flutter gen-l10n`, and update iOS supported locales in `ios/Runner/Info.plist` and the Xcode project. English is the default fallback.

```dart
final strings = AppLocalizations.of(context);
Text(strings.welcomeTitle);
```

## Common widgets

Import the shared barrel:

```dart
import 'package:zynact_flutter_template/widgets/widgets.dart';
```

- `PrimaryAppBar` supports text or widget titles, custom leading and back actions, trailing actions and a bottom widget.
- `PrimaryButton`, `PrimaryIconButton` and `ErrorButton` support filled/outlined styles, disabled and loading states.
- `PrimaryTextFormField`, `OtpInputField` and `PhoneInputField` provide reusable form controls.
- `PrimaryCachedImage` loads cached remote images with customizable size, fit, corners, shimmer and error placeholders.
- `PrimaryShimmer` animates arbitrary skeleton layouts, and `SkeletonBox` supports rectangular, rounded and circular placeholders.
- `BouncingDots` and `LoadingDialog` provide loading indicators.
- `AppDialog.show` displays reusable dialogs; `AppDialog.confirm` returns a boolean confirmation result.
- `EmptyState`, `ErrorState` and `AppSnackbar.show` display reusable status and feedback UI.

```dart
PrimaryAppBar(titleText: strings.appTitle)

PrimaryShimmer(
  child: Column(
    children: const [
      SkeletonBox.circle(size: 48),
      SkeletonBox(
        width: 160,
        height: 16,
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
    ],
  ),
)

PrimaryCachedImage(
  imageUrl: imageUrl,
  width: 120,
  height: 120,
  borderRadius: BorderRadius.circular(12),
)
```

Pass user-facing labels and messages from your localization resources to shared widgets. The theme provides default component styling.

## Checks

After dependency setup, format Dart code and run static analysis:

```sh
dart format lib
flutter analyze --no-pub
```
