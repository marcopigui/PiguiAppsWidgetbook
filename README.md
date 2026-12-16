# pigui_apps_widgetbook

Shared Flutter design system for Pigui Rewards, Business and Scan.

- `lib/` — the library. Consuming apps import only `package:pigui_apps_widgetbook/pigui_apps_widgetbook.dart`.
- `widgetbook/` — the Widgetbook catalogue. It depends on the library by path and is not a dependency of it.
- `CLAUDE.md` — project rules and approved decisions.
- `CHANGELOG.md` — versions. Apps pin a version with a git tag.

## Run the catalogue

```sh
cd widgetbook
flutter pub get
flutter run -d chrome
```

## Test

```sh
flutter analyze
flutter test
(cd widgetbook && flutter analyze && flutter test)
```

## Use from an app

See `docs/MIGRATION.md`.
