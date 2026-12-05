# Edura 📚

Edura is a Flutter learning platform for **teachers** and **students**.
It includes lessons, exams, homework, chat, analytics, notifications, and profile management in one app.

## ✨ Features

- 👩‍🏫 **Teacher tools**: dashboard, exams, students, grades, schedules, and profile settings.
- 👨‍🎓 **Student tools**: lessons, homework, exam flows, attendance, achievements, and leaderboard.
- 🔐 **Authentication**: email/password and Google sign-in.
- 🌐 **Localization**: Arabic and English support using Flutter l10n + ARB.
- ☁️ **Backend**: Supabase + Firebase services.
- 🧱 **State management**: BLoC/Cubit architecture.

## 🏗️ Tech Stack

- **Framework**: Flutter (Dart)
- **Architecture**: Feature-based + Cubit/BLoC
- **DI**: `get_it` + `injectable`
- **Backend/Auth**: `supabase_flutter`
- **Messaging**: `firebase_messaging`
- **Storage**: `hive_ce`
- **Networking**: `dio`

## 📁 Project Structure

```text
lib/
  core/                # shared app infrastructure (DI, resources, utils, localization)
  l10n/                # ARB and generated localization files
  presentation/        # UI + feature modules (auth, teacher, student)
  edura_app.dart       # app root
  main.dart            # app bootstrap (Firebase, Supabase, Hive, DI)
```

## 🚀 Getting Started

### 1) Prerequisites

- Flutter SDK installed
- Android Studio or VS Code
- Android/iOS emulator or physical device

Check your Flutter setup:

```powershell
flutter doctor
```

### 2) Install dependencies

```powershell
flutter pub get
```

### 3) Configure environment

Before running, make sure your project is configured for:

- Supabase URL and publishable key
- Google sign-in client ID
- Firebase configuration (`lib/firebase_options.dart`)

> Note: keep secrets out of source control for production apps.

### 4) Generate localization (if needed)

Localization is enabled with Flutter gen-l10n. If you update ARB files in `lib/l10n/`, run:

```powershell
flutter gen-l10n
```

### 5) Run the app

```powershell
flutter run
```

## 🌍 Localization

- Translation files are in `lib/l10n/`.
- Main ARB files:
  - `lib/l10n/app_en.arb`
  - `lib/l10n/app_ar.arb`

When adding new keys:

1. Add the key/value in both ARB files.
2. Run `flutter gen-l10n`.
3. Use generated getters from `AppLocalizations`.

## 🧪 Testing

Run all tests:

```powershell
flutter test
```

## 🛠️ Useful Commands

```powershell
flutter clean
flutter pub get
flutter run
```

## 🤝 Contributing

Contributions are welcome.

- Create a feature branch.
- Keep code style consistent.
- Add/update tests where needed.
- Open a pull request with a clear description.

## 📄 License

Add your preferred license here (for example: MIT).
