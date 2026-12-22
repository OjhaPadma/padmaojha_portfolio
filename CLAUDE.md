# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

Flutter SDK must match `environment.sdk` in `pubspec.yaml` (Dart `^3.12.2`). Commands below come from the README and `.github/workflows/deploy.yml`.

```bash
flutter pub get                      # install deps
flutter run -d chrome                # run locally (r = hot reload, R = hot restart)
flutter analyze                      # static analysis (flutter_lints via analysis_options.yaml)
dart format .                        # format; CI uses: dart format --output=none --set-exit-if-changed .
flutter test                         # all tests
flutter test test/widget_test.dart   # single file
flutter test --plain-name "nav bar shows section links"   # single test by name
```

Production builds differ only by `--base-href`:

```bash
flutter build web --release --base-href /padmaojha_portfolio/   # GitHub Pages (CI)
flutter build web --release --base-href /                       # Vercel / root domain
```

Output is `build/web`. Do not mix the two base-hrefs on one host.

## Architecture

This is a single-page Flutter Web site, not a multi-route app. There is no state-management library; the only dynamic state is the mobile-menu flag and scroll positions.

**Content is data, layout is code.** `lib/data/portfolio_content.dart` (`PortfolioContent`) is the single source of truth for all visible copy, links, skill groups, projects, experience, education, and services. Models in `lib/data/models/` are plain classes. Editing copy usually means editing this file only. The meta description and title are duplicated in `web/index.html` and `PortfolioContent`; update both if they change.

**Navigation is wired in one place.** `lib/pages/home_page.dart` (`HomePage`) owns a `GlobalKey` per section and a `ScrollController`. It passes the keys into `AppNavBar` (`lib/widgets/common/app_nav_bar.dart`) as `NavItem`s and scrolls with `Scrollable.ensureVisible`. Sections with navigation targets must be wrapped in `KeyedSubtree(key: ...)` in `HomePage.build`. Adding a new nav target means: add a key, add a `NavItem`, and wrap the section. The page body is a `SingleChildScrollView` inside a `SelectionArea`.

**Section composition.** Each section in `lib/sections/` is a self-contained widget that reads from `PortfolioContent` and wraps its body in `SectionContainer` (`lib/widgets/common/`) for consistent title and padding. `HeroSection` is the only one that takes a callback (`onContact`), used to scroll to the contact section.

**Responsive layout.** Breakpoints live in `lib/core/constants/app_breakpoints.dart`; `Responsive` (`lib/core/utils/responsive.dart`) maps width to `mobile`/`tablet`/`desktop`. Most layouts use `LayoutBuilder` against `constraints.maxWidth` directly (e.g. the project grid's 1/2/3 columns), so check both when changing breakpoints.

**Theme.** Glassmorphism, with light and dark modes. `AppTheme.light()` / `AppTheme.dark()` (`lib/core/theme/app_theme.dart`) register two `ThemeExtension`s: `AppTokens` (semantic colours, read with `context.tokens`) and `GlassTheme` (frosted fill, border, blur sigma, ambient mesh colours, read with `context.glass`). Raw palette values live in `AppColors`, spacing in `AppSpacing`. The mode lives in `themeModeNotifier` (`theme_controller.dart`) and is toggled from the nav bar. Frosted panels use `GlassSurface`; `GlassBackdrop` paints the fixed ambient mesh behind the page. Keep blurred surfaces on screen to six or fewer (`blur: false` for small repeated tiles). Full rules: `.claude/skills/portfolio-theme/SKILL.md`.

**Animation.** Sections are wrapped in `ScrollReveal` (`lib/widgets/animations/scroll_reveal.dart`), a fade + slide built on `flutter_animate`. It runs on build, not on scroll-into-view.

**Resume download is environment-dependent.** `UrlHelper.openResume()` (`lib/core/utils/url_helper.dart`) behaves differently in debug and release on web: release opens `resume/Padma_Ojha.pdf` relative to the base href; debug loads the bundled asset and opens it as a base64 data URI. The same PDF exists in two places that must stay identical: `assets/resume/Padma_Ojha.pdf` (bundled asset, used in debug and declared in `pubspec.yaml`) and `web/resume/Padma_Ojha.pdf` (served in production). Replace both when the résumé changes.

**Deployment.** Two targets share the same code:
- GitHub Pages: `.github/workflows/deploy.yml` runs format check, `flutter analyze`, `flutter test`, then builds with the `/padmaojha_portfolio/` base href on push to `main`. CI fails on any formatting diff.
- Vercel: `vercel.json` runs `tool/vercel_build.sh`, which clones Flutter stable into `~/flutter` if missing, then builds with base href `/`.

**Platform folders.** `android/` and `ios/` are scaffolding from `flutter create`; the site is only built and tested for web.
