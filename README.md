# Edura 📚

Edura is a Flutter educational platform for **teachers** and **students**.
It combines lessons, homework, exams, analytics, messaging, and profile tools in one application.

---

## 🎯 Project Goal

Edura helps schools and instructors manage teaching and learning in a simple digital flow:

- 👩‍🏫 Teachers publish lessons, assignments, and exams.
- 👨‍🎓 Students learn, submit work, and track progress.
- 📊 Both sides get useful insights (performance, progress, attendance, and activity).

---

## ✨ Core Features

- 🔐 **Authentication**
  - Email/password login
  - Google sign-in

- 👩‍🏫 **Teacher Experience**
  - Dashboard analytics and activity
  - Student and class management
  - Lesson and homework management
  - Exam creation and results review
  - Chats and profile settings

- 👨‍🎓 **Student Experience**
  - Lesson browsing and progress tracking
  - Homework and exam participation
  - Attendance, achievements, and leaderboard
  - Notifications and personal profile

- 🌍 **Localization**
  - Arabic and English support with Flutter l10n + ARB

- ☁️ **Backend & Services**
  - Supabase for auth/data workflows
  - Firebase for app services such as messaging

---

## 🏗️ Tech Stack

- **Framework**: Flutter (Dart)
- **State Management**: `flutter_bloc` (Cubit/BLoC)
- **Dependency Injection**: `get_it` + `injectable`
- **Backend/Auth**: `supabase_flutter`
- **Cloud Services**: `firebase_core`, `firebase_messaging`
- **Networking**: `dio`
- **Local Storage**: `hive_ce`
- **Media & Files**: `video_player`, `chewie`, `file_picker`, `image_picker`
- **Charts & UI Utilities**: `fl_chart`, `flutter_screenutil`, and more

---

## 🧭 App Navigation (Tabs Explanation)

### Student Tabs

1. **Home**
   - Main student overview screen.
   - Shows important updates, notifications, and quick indicators.

2. **Lessons**
   - Contains lesson content and learning material.
   - Supports following learning progress.

3. **Exams**
   - Shows available exams and exam states.
   - Lets students take exams and view outcomes.

4. **Profile**
   - Student personal area.
   - Includes schedule, notes, attendance, achievements, leaderboard, and account data.

### Teacher Tabs

1. **Dashboard**
   - Teacher control center.
   - Shows analytics, activities, and summary metrics.

2. **Students**
   - Student-related management and monitoring.
   - Helps track progress and class-level data.

3. **Lessons**
   - Create and manage lessons.
   - Add homework and review submissions.

4. **Chats**
   - Communication area for teacher messaging.

5. **Profile**
   - Teacher account/settings area.
   - Includes classes/subjects, schedules, grades, payments/settings, and exam summary.

---

## 📁 Project Structure (What Each Folder Does)

```text
lib/
  core/                # shared infrastructure: DI, resources, helpers, errors, localization helpers
  l10n/                # localization ARB files + generated localization classes
  presentation/        # feature modules (auth, student, teacher) with UI/view-model/data layers
  config/              # global app-level configuration (theme, etc.)
  edura_app.dart       # root widget and app-level setup
  main.dart            # entry point: Firebase, Supabase, Hive, DI initialization
```

### Important Notes

- `core/` contains reusable building blocks used by multiple features.
- `presentation/` is organized by feature and role (student/teacher).
- Many features follow a pattern: **view** -> **view_model (Cubit)** -> **data sources/repositories**.

---

## 🚀 Getting Started

### 1) Prerequisites

- Flutter SDK installed
- Android Studio or VS Code
- Emulator or physical Android/iOS device

Check setup:

```powershell
flutter doctor
```

### 2) Install dependencies

```powershell
flutter pub get
```

### 3) Configure project services

Make sure these are correctly configured before running:

- Supabase URL + publishable key
- Google sign-in client ID
- Firebase configuration (`lib/firebase_options.dart`)

> Security note: do not expose production secrets in public repositories.

### 4) Generate localization files (if ARB changed)

```powershell
flutter gen-l10n
```

### 5) Run the app

```powershell
flutter run
```

---

## 🌍 Localization Guide (AR/EN)

Localization files:

- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`

When adding new text:

1. Add the same key to both ARB files.
2. Put English text in `app_en.arb` and Arabic text in `app_ar.arb`.
3. Regenerate localization with `flutter gen-l10n`.
4. Use it in code via `AppLocalizations.of(context)!`.

Example usage in widget code:

```dart
final l10 = AppLocalizations.of(context)!;
Text(l10.examsResults);
```

---

## 🧪 Testing

Run all tests:

```powershell
flutter test
```

Optional checks:

```powershell
flutter analyze
```

---

## 🛠️ Useful Commands

```powershell
flutter clean
flutter pub get
flutter gen-l10n
flutter run
flutter test
```

---

## 🤝 Contributing

Contributions are welcome.

1. Create a feature branch.
2. Keep naming and folder structure consistent.
3. Add/update tests where possible.
4. Open a PR with clear summary and screenshots when UI changes are included.

---

## 🖼️ Screenshots (Add Yours Here)

Replace placeholders below with real screenshots:

- `[Screenshot: Student Home]`
- `[Screenshot: Student Lessons]`
- `[Screenshot: Student Exams]`
- `[Screenshot: Student Profile]`
- `[Screenshot: Teacher Dashboard]`
- `[Screenshot: Teacher Students]`
- `[Screenshot: Teacher Lessons]`
- `[Screenshot: Teacher Chats]`
- `[Screenshot: Teacher Profile]`

---

## 📄 License

Add your preferred license here (for example: MIT).
