# Changelog

## 0.2.0

Density scaling now matches Pigui Rewards.

- Values are compensated by the device density, as Rewards does: `factor = devicePixelRatio / 2.6` on Android and iOS, and `1.0` on web. Dimensions use `value / factor` (iOS: `value / sqrt(factor)`). Font sizes use `size / min(factor, 1.4)` on every platform.
- Typography, entry metrics, radii, icon sizes, control heights and form width are scaled. Control heights never go below the 48 touch minimum.
- The text scale from the system (`TextScaler`) is applied once, by Flutter, on top of these values. Nothing reads or multiplies it in the library.
- `PiguiTheme.of(context)` returns the theme already resolved for the current view. Its `typography`, `controlHeight`, `buttonRadius` and `fieldRadius` follow the density. No API was removed.
- Visible change: on high-density Android phones the entry screens are smaller than in 0.1.0, and they now match Rewards. On web and at density 2.6 nothing changes.
- New internal class `PiguiScaledMetrics` (not exported).
- Widgetbook: typography labels show base sizes; new tests for the scale formula, the entry metrics and the text-scale matrix (1.0, 1.3, 1.5, 2.0 at densities 2.6 and 3.5).

## 0.1.0

First internal version. Stages 0–5 of the plan, approved one by one.

- Brand themes: Rewards, Business (derived colors) and Scan (teal accent). Each brand is configuration only.
- Components: `PiguiButton` (5 variants), `PiguiLabeledTextField`, `PiguiBalancedText`, `PiguiPasswordToggle`.
- Screens: permissions, login (with optional legal consent), registration (page shell, phone, password, choice card, code input, resend row) and splash.
- Splash assets are passed by each app; the library ships no brand videos.
- Poppins 400/500/600/700 (OFL) bundled in the library.
- Widgetbook lives in `widgetbook/` and is not a dependency of the library.
