# Danna mobile app

Bilingual (Arabic/English, RTL-aware) Flutter client for neonatal incubator discovery and booking.

## Architecture

- Feature-first folders under `lib/features/*` (`data`, `presentation`).
- Riverpod 3 for state, Dio for HTTP, go_router for navigation, ARB localization.
- Typed manual models (no code generation) and a single `ApiClient` for auth, retries and failure mapping.
- No Firebase. Messages and notifications are derived from polling.

## Setup

```bash
flutter pub get
flutter gen-l10n
flutter analyze
flutter test
```

The API base URL is intentionally pinned to the production Railway service in
`lib/core/constants/api_constants.dart`.

### Android secrets

`android/local.properties` (git-ignored) must contain the Google Maps key:

```properties
maps.api.key=<your-android-maps-api-key>
```

It is injected into the manifest as `${MAPS_API_KEY}` via
`android/app/build.gradle.kts`. Never commit a key into `AndroidManifest.xml`.

### Release signing

Create `android/key.properties` (git-ignored) with:

```properties
storeFile=../upload-keystore.jks
storePassword=<password>
keyAlias=<alias>
keyPassword=<password>
```

Place the keystore outside version control. When `key.properties` is absent the
release build falls back to debug signing for local verification only; do not
publish such a build.

```bash
flutter build appbundle --release
flutter build apk --release
```

## Backend

The mobile API lives in the separate `DANNA/backend` repository. Messaging is
additive: five patient endpoints and three hospital endpoints, backed by two
new tables. Admin dashboard behaviour is unchanged.

## Quality checks

```bash
flutter analyze
flutter test
flutter build apk --debug --no-pub
```

Release builds should be smoke-tested on a real device before rollout.
