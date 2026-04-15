# Project Overview

This is an Expo project that does **not** use React Native for UI. Instead, it uses native UI frameworks directly:

- **iOS**: SwiftUI — native code lives in the `ios/` directory
- **Android**: Jetpack Compose — native code lives in the `android/` directory
- **Web**: Disabled (not a target platform)

## Key Constraints

- **No `npx expo prebuild`** — the native projects in `ios/` and `android/` are manually maintained, not generated. Do not run prebuild or suggest regenerating them.
- **No React Native UI** — do not write React Native components or JSX for mobile screens. All mobile UI is built with SwiftUI (iOS) and Jetpack Compose (Android).
- **No Expo Go or HMR for previews** - create new builds for all native changes.
- **Builds with EAS** — use `eas build` for building. Build profiles are defined in `eas.json`. The JS bundle step and Expo Doctor are disabled in EAS builds.
- **Platforms**: iOS and Android only (`app.json` → `platforms: ["ios", "android"]`).
- **iOS deployment target**: 18.0