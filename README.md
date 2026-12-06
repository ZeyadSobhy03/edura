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

## 👥 App Roles and Tabs

Edura has two role-based experiences. Users choose **Student** or **Teacher** when signing in, and each role has its own tabs and tools.

### Student experience

- **Home** — See learning stats, announcements, recent lessons, and shortcuts to lessons, exams, chats, and the schedule.
- **Lessons** — Browse lesson videos and materials, then follow lesson progress.
- **Exams** — Browse exams by status (available, upcoming, completed, or closed), take available exams, and review results. The screenshot below shows the completed-exams view.
- **Chats** — Message teachers and read conversations.
- **Profile** — Review personal progress and open schedule, homework, achievements, attendance, notes, and account settings.

### Teacher experience

- **Dashboard** — Review class and activity summaries, recent updates, and quick actions such as adding a lesson or creating an exam.
- **Lessons** — Create and manage lessons, upload videos and PDFs, add homework, and record attendance.
- **Students** — Search and review the student roster, grades, attendance, and progress.
- **Chats** — Communicate with students.
- **Profile** — Manage teacher details, subjects and classes, payments, analytics, settings, and exam results.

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

## 🖼️ App Screenshots

Screenshots below show the main tab for each role. Edura supports both English and Arabic; these captures show the Arabic interface.

### Student tabs

<details>
<summary>Home</summary>
<img src="phots/photo_1_2026-12-06_20-35-33.jpg" alt="Student Home tab" width="320">
</details>

<details>
<summary>Lessons</summary>
<img src="phots/photo_3_2026-12-06_20-35-33.jpg" alt="Student Lessons tab" width="320">
</details>

<details>
<summary>Exams</summary>
<img src="phots/photo_7_2026-12-06_20-35-34.jpg" alt="Student Exams tab showing completed exams and results" width="320">
</details>

<details>
<summary>Chats</summary>
<img src="phots/photo_10_2026-12-06_20-35-34.jpg" alt="Student conversation with a teacher" width="320">
</details>

<details>
<summary>Profile</summary>
<img src="phots/photo_11_2026-12-06_20-35-34.jpg" alt="Student Profile tab" width="320">
</details>

### Teacher tabs

<details>
<summary>Dashboard</summary>
<img src="phots/photo_23_2026-12-06_20-35-34.jpg" alt="Teacher Dashboard tab" width="320">
</details>

<details>
<summary>Lessons</summary>
<img src="phots/photo_25_2026-12-06_20-35-34.jpg" alt="Teacher Lessons tab" width="320">
</details>

<details>
<summary>Students</summary>
<img src="phots/photo_32_2026-12-06_20-35-34.jpg" alt="Teacher Students tab" width="320">
</details>

<details>
<summary>Chats</summary>
<img src="phots/photo_35_2026-12-06_20-35-34.jpg" alt="Teacher Chats tab" width="320">
</details>

<details>
<summary>Profile</summary>
<img src="phots/photo_36_2026-12-06_20-35-34.jpg" alt="Teacher Profile tab" width="320">
</details>

---

## 📄 License

Add your preferred license here (for example: MIT).
