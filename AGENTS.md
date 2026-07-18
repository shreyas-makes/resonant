# Resonant agent rules

- Resonant is primarily a native macOS app. Treat Mac compatibility and desktop interaction as default acceptance criteria for every change.
- Build and test the app with a macOS destination, and prefer macOS-native controls and AppKit APIs.
- Do not introduce iOS-only or UIKit code unless the user explicitly asks for an iOS target. If cross-platform support is added later, keep the Mac experience first-class.
