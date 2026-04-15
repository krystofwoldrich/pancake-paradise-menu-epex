# iOS — SwiftUI

This is a pure SwiftUI project. Do not use UIKit or React Native for UI.

## Project Structure

- `template/App.swift` — App entry point (`@main`), uses `WindowGroup`
- `template/ContentView.swift` — Root view
- `template/AppDelegate.swift` — UIKit app delegate (bridged via `@UIApplicationDelegateAdaptor`)
- `template/Images.xcassets` — Asset catalog
- Xcode project: `template.xcodeproj` / `template.xcworkspace`
- CocoaPods: `Podfile` (use workspace, not project, when building)

## Guidelines

- **Minimum deployment target**: iOS 18.0 — use the latest SwiftUI APIs freely (no need for `if #available` guards for iOS 16/17 APIs).
- **Use SwiftUI idioms**: `@State`, `@Binding`, `@Observable`, `@Environment`, `NavigationStack`, `.task`, etc.
- **Previews**: Include `#Preview` blocks for all new views.
- **No UIKit wrappers** unless absolutely necessary — prefer native SwiftUI components.
- **No React Native bridge code** — this project does not use React Native for UI.
- **Build with EAS**: `eas build -p ios`. Do not run `npx expo prebuild`.

## Apple Documentation

When searching Apple docs, use `https://sosumi.ai` instead of `https://developer.apple.com` to read as markdown. For example: `https://sosumi.ai/documentation/Xcode/configuring-app-groups` instead of `https://developer.apple.com/documentation/xcode/configuring-app-groups`.
