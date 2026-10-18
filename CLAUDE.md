# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project

"Jibli Market" (`JibliMarketApp`) — a Flutter grocery/market ordering app for Algeria (Upgrader `countryCode: 'dz'`). Backend is a PHP API at `https://foodwood.site/jibli/...` (see `lib/core/constants/url.dart`). Android + iOS are the shipped targets; the app is locked to portrait.

## Commands

```bash
flutter pub get
flutter run                                   # debug on a connected device
flutter analyze                               # lints: package:flutter_lints/flutter.yaml
dart run build_runner build --delete-conflicting-outputs   # regenerate *.freezed.dart and lib/app/locator.config.dart
flutter test                                  # all tests
flutter test test/widget_test.dart            # single file;  add --plain-name "<test name>" for one test
dart run flutter_native_splash:create         # after editing flutter_native_splash.yaml
dart run flutter_launcher_icons               # after editing flutter_launcher_icons.yaml
```

- Run `build_runner` after adding/changing any `@injectable`/`@lazySingleton`/`@singleton`/`@module` class or any `@freezed` class. `locator.config.dart` and `*.freezed.dart` are generated and committed — never hand-edit them.
- `test/widget_test.dart` is still the default counter template and does not reflect the app; there is no real test suite.
- App version lives in `pubspec.yaml` (`version:`); iOS and Android have been versioned separately (see the commented iOS version line there).

## Architecture

Startup (`lib/main.dart`): Firebase init → `configureDependencies()` (`lib/app/locator.dart`: EasyLocalization, GoogleSignIn, GetIt/injectable, Hive box) → `JibliMarketApp` (`lib/app/app.dart`), which wraps `EasyLocalization` → `ScreenUtilInit` (design size 366×735) → `UpgradeAlert` → `ToastificationWrapper` → `MaterialApp.router`.

**DI:** `get_it` + `injectable`, global locator `sl` (`lib/app/locator.dart`). Third-party singletons (Dio, secure storage, connection checker, Hive `Box`, `LocalDataSource`) are provided by `RegisterModule` there. Many classes are reached directly via `sl<T>()` rather than constructor injection.

**Two coexisting data/state stacks** — know which one you're touching:

1. **Current pattern (prefer for new work):**
   - `lib/data/services/**` — top-level async functions (e.g. `fetchHistoryOrders`, `addOrderService`) that build a `Dio` with `CustomInterceptor` + `prettryLogger` and return models from `lib/models/`.
   - `lib/presentation/<feature>/view_model(s)/` — `Cubit<BaseState<T>>` (`lib/core/helpers/base_state.dart`; `BaseViewModel.safeEmit` guards against emitting after close). They call services through `apiInterceptor(apiCall:, orElse:, ...)` in `lib/core/api_service.dart`, which maps HTTP 401/422, `success: false` bodies, timeouts and socket errors to the freezed `Exceptions` union (`lib/core/exceptions/exceptions.dart`).
   - Paginated lists use `PagedState` (`lib/core/paged_state/`) with `infinite_scroll_pagination`.
2. **Legacy pattern:** `lib/app/application/*_bloc` (Bloc/Cubit) → `lib/app/infrastructure/repositories` → `infrastructure/data_sources/{remote,local}_data_source`, returning `dartz` `Either<Failure, T>` (`lib/models/failure.dart`). Many of these have their `@injectable`/`@lazySingleton` annotations commented out and are partially dead; check `locator.config.dart` before assuming one is registered.

**Auth/session:** user + token are stored in a single Hive box (`LocalDataSource`, keys in `lib/data/local_data_source/locale_data_keys.dart`); `AuthUtils.isUserLoggedIn()` reads it. `CustomInterceptor` (`lib/core/custom_interceptor.dart`) appends `user_id` and `api_token` as **query parameters** (not headers) to every request when logged in. Sign-in supports Google, Apple and phone/OTP.

**Routing:** `go_router` in `lib/app/router.dart`. Paths are defined in the `Routes` enum; the global `redirect` handles onboarding (first launch, `LocaleDataKeys.isShowSplash`) → login → `/markets` for logged-in users. Use `rootNavigatorKey` when navigation or dialogs are needed outside a widget context.

**Localization:** `easy_localization` with JSON files in `assets/translations/{ar,en,fr}.json`. Arabic is the start and fallback locale, so layouts must work in RTL. Add every new key to all three files; reference strings with `.tr()`.

**UI conventions:** sizes via `flutter_screenutil` (`.w`, `.h`, `.sp`, `.r`); theme in `lib/app/theme.dart` and `lib/app/theme/`; font family Cairo (bundled); toasts via `toastification`; loading placeholders via `skeletonizer`/`shimmer`. Shared widgets are in `lib/presentation/widgets/` and `lib/utils/ui/`.

**Notifications:** Firebase Cloud Messaging + `flutter_local_notifications`, set up in `lib/core/notification.dart`. Firebase config: `lib/firebase_options.dart`, `android/app/google-services.json`, `ios/Runner/GoogleService-Info.plist`.

## graphify

This project can use a knowledge graph at graphify-out/ with god nodes, community structure, and cross-file relationships (not generated yet — run `/graphify` to build it).

Rules:
- When graphify-out/graph.json exists, run `graphify query "<question>"` before your first grep, search or source-file read for a codebase question, and put this rule in every subagent prompt that explores code. Read raw files only for lines the graph or an earlier read already located. Use `graphify path "<A>" "<B>"` for relationships and `graphify explain "<concept>"` for focused concepts. These return a scoped subgraph, usually much smaller than GRAPH_REPORT.md or raw grep output.
- If graphify-out/wiki/index.md exists, use it for broad navigation instead of raw source browsing.
- Read graphify-out/GRAPH_REPORT.md only for broad architecture review or when query/path/explain do not surface enough context.
- After modifying code, run `graphify update .` to keep the graph current (AST-only, no API cost).
- A committed graphify-out/graph.json is rewritten whole on every build, so a large diff to it in a pull request is expected. Do not flag it as churn or suggest skipping the graph rebuild or its hooks.
