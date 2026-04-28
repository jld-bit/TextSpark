# MatchMuse (SwiftUI iPhone App)

MatchMuse is an original, playful compatibility calculator built with **SwiftUI + MVVM** for **iPhone only**.

> Disclaimer: All compatibility results are randomly generated and provided for entertainment purposes only.

## Features
- Input two names
- Generate a random compatibility percentage locally
- Show explanation text based on score band
- Animated circular score reveal
- Save results locally (UserDefaults)
- Share any generated result with Share Sheet
- Bright romantic gradient UI, App Store friendly

## Project Structure

```
MatchMuse/
  App/
    MatchMuseApp.swift
  Models/
    CompatibilityResult.swift
  ViewModels/
    CompatibilityViewModel.swift
  Views/
    CompatibilityView.swift
  Services/
    CompatibilityGenerator.swift
    ResultsStore.swift
  Resources/
    Assets.xcassets
  Preview Content/
    Preview Assets.xcassets
MatchMuse.xcodeproj/
```

## Requirements
- Xcode 16+
- iOS 17+
- Swift 5+

## Run Instructions
1. Open `MatchMuse.xcodeproj` in Xcode.
2. Select the `MatchMuse` scheme.
3. Pick an iPhone simulator (e.g., iPhone 16).
4. Build and run (`⌘R`).

## Notes
- No third-party SDKs used.
- No network calls required.
- Results are generated on-device via `Int.random(in:)`.
