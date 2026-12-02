# StyleTS — CSS3344 Lab 04

Android Media, Storage & App Theme. A Flutter Android app for saving outfit
photos ("fits") by aesthetic.

## Features

- **Log in / Sign up** with a local account (salted SHA-256 password hash).
- **Choose your aesthetic**: the whole app takes the colour of the style you pick.
- **Camera** (`camera` package): take an outfit photo with permission and
  app-lifecycle handling.
- **Local SQLite storage** (`sqflite`): users and outfits, with each photo
  stored as a JPEG **BLOB** in `styles.db`.
- **My Wardrobe**: staggered photo grid, full-screen viewer with pinch-zoom,
  and delete. The Android Back button is handled with `PopScope`.
- **Light / Dark theme** (final task): the toggle in the wardrobe header saves
  `app_theme_mode` (`dark` / `light`) with `flutter_secure_storage`, which is
  encrypted with a key held in the **Android Keystore**.

## Files (`lib/`)

| File | Purpose |
| --- | --- |
| `models.dart` | Aesthetic list, `User`, `Outfit`, `AuthException` |
| `theme.dart` | Colours, fonts, `appTheme()` (dark + light) and shared widgets |
| `theme_prefs.dart` | `ThemePrefs.loadThemeMode()` / `saveThemeMode()` (Android Keystore) |
| `database.dart` | SQLite data access (photos as BLOBs) |
| `camera_screen.dart` | Real camera screen |
| `auth_screen.dart` | Log in / Sign up |
| `aesthetic_screen.dart` | Choose your aesthetic |
| `wardrobe_screen.dart` | My Wardrobe grid, theme toggle, Back button |
| `add_outfit_sheet.dart` | New fit bottom sheet |
| `outfit_view_page.dart` | Full-screen viewer and delete |
| `main.dart` | Starts the app and chooses the screen |

## Run and test

```
flutter pub get
flutter run
flutter test -j 1 -r expanded   # 11 tests: database + phone/desktop layout
```

Requires Android minSdk 24 (set in `android/app/build.gradle.kts`).
