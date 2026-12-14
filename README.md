# Nurtory Mobile

A Flutter app (Android and iOS) for tracking a baby's feeds, diapers, pumping, sleep, and growth. It shares its Supabase backend with an existing web app.

**Status:** project setup. Features are not built yet. See the [roadmap](docs/ROADMAP.md) (in Indonesian).

## Run it

Requires Flutter 3.50.1 or newer on the stable channel.

```bash
cp env/example.json env/dev.json   # then fill in your Supabase URL and anon key
flutter pub get
flutter run --dart-define-from-file=env/dev.json
```

Generated code is committed. After changing a Riverpod provider, a Freezed model, or a Drift table, run `dart run build_runner build`. After changing a translation in `lib/l10n/*.arb`, run `flutter gen-l10n`.

## Checks

```bash
dart format --set-exit-if-changed .
flutter analyze
flutter test
```

## Documents

[Product requirements](docs/PRD.md) · [Architecture](docs/ARCHITECTURE.md) · [Data model](docs/DATA_MODEL.md) · [Design](docs/DESIGN.md) · [Roadmap](docs/ROADMAP.md)
