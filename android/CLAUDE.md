# Android — Jetpack Compose

This is a pure Jetpack Compose project. Do not use XML layouts or React Native for UI.

## Project Structure

- `app/src/main/java/com/agent/template/MainActivity.kt` — Entry point, uses `setContent` with `MaterialTheme`
- `app/src/main/java/com/agent/template/MainApplication.kt` — Application class
- `app/src/main/AndroidManifest.xml` — App manifest
- `app/src/main/res/` — Resources (icons, colors, styles, strings)
- `app/build.gradle` — App-level build config with Compose enabled
- `build.gradle` — Root build config

## Build Configuration

- **Kotlin**: 2.1.10 with Compose compiler plugin
- **Compose BOM**: 2025.02.00
- **Material 3**: `androidx.compose.material3:material3`
- **compileSdk / targetSdk**: 35
- **minSdk**: 24
- **JVM target**: 17
- **AGP**: 8.8.0

## Guidelines

- **Use Compose idioms**: `remember`, `mutableStateOf`, `LaunchedEffect`, `Modifier`, `NavHost`, etc.
- **Material 3**: Use `MaterialTheme` and M3 components throughout.
- **Previews**: Include `@Preview` composables for all new screens/components.
- **No XML layouts** — all UI must be Jetpack Compose.
- **No React Native bridge code** — this project does not use React Native for UI.
- **Build with EAS**: `eas build -p android`. Do not run `npx expo prebuild`.
