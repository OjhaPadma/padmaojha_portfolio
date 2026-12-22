---
name: portfolio-theme
description: Glassmorphism light/dark theme tokens, blur rules, and toggle conventions for this Flutter Web portfolio.
---

# Portfolio Glassmorphism Theme Rules

## Core Constraints
- Never hardcode `Colors.*`, hex values, `BorderRadius`, or blur sigma values inside widgets.
- Read standard colors and text from `Theme.of(context).colorScheme` and `Theme.of(context).textTheme`.
- Read glass surface tokens (fill, border, blur sigma, ambient gradient colors) from `Theme.of(context).extension<GlassTheme>()!`.
- Always paint an ambient gradient or soft radial mesh behind frosted surfaces; never place blur over a flat solid color.

## Glass Surface Rules
- Wrap every frosted container in `ClipRRect` with matching `BorderRadius` before `BackdropFilter`.
- Keep simultaneous visible `BackdropFilter` layers on one viewport to 6 or fewer so Flutter Web scrolling stays smooth.
- Use a `1.0` logical pixel hairline border from `glass.borderColor` on every frosted card, navbar, and chip.
- Use `sigmaX: glass.blurSigma, sigmaY: glass.blurSigma` (16 in light mode, 20 in dark mode).

## Light vs. Dark Contrast
- Light mode uses frosted milky white fills (`alpha: 0.62`), crisp white borders (`alpha: 0.80`), and deep slate text (`#0F172A`).
- Dark mode uses translucent slate fills (`alpha: 0.42`), subtle light borders (`alpha: 0.16`), and soft off-white text (`#F8FAFC`).
- Maintain at least `4.5:1` contrast for body text on top of frosted panels.
- Expose a theme toggle (`ThemeMode.light` / `ThemeMode.dark`) in the top navigation bar and animate changes smoothly via `AnimatedTheme` / `MaterialApp.themeAnimationDuration`.
