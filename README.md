# Local Guide 3.0 — Riyadh & Al Kharj

New bottom navigation: Explore, Profile, Settings. Switch Arabic/English in Settings, including RTL/LTR and place names. Dark mode toggle. Guest profile (no real accounts). Search, city/category filters, favorites, maps, source links.

## Run

Open the inner `local_guide_real_ready` folder (the one containing `pubspec.yaml`).

```powershell
& "C:\src\flutter\bin\flutter.bat" pub get
& "C:\src\flutter\bin\flutter.bat" analyze
& "C:\src\flutter\bin\flutter.bat" run -d emulator-5554
```

## Important limitations

Favorites, selected language and theme are currently in-memory and reset on restart. Profile is guest-only. No real authentication, reviews, payments, or verified listings database. Some businesses are exploratory brand listings; photos are illustrative. Verify locations and branches independently.

This ZIP contains source code, not a built APK or deployed website.


## New branding and demo profile
- Android launcher icon is installed in `android/app/src/main/res/mipmap-*`.
- Web favicon, manifest and web app icons are included under `web/`.
- The profile tab has a **local demo sign-in** using name and email, with sign-out. No passwords, authentication server, persistent accounts or email verification are implemented. The demo identity is cleared when the app restarts.
- The interface supports Arabic and English.
- From the Flutter project root run `flutter pub get`, `flutter analyze`, then `flutter run -d emulator-5554`.
- For web: `flutter run -d chrome` or `flutter build web` (Flutter web SDK support required).
