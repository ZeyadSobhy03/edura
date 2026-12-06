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

#### Home

<img src="phots/photo_1_2026-12-06_20-35-33.jpg" alt="Student Home tab" width="320">

#### Lessons

<img src="phots/photo_3_2026-12-06_20-35-33.jpg" alt="Student Lessons tab" width="320">

#### Exams

<img src="phots/photo_7_2026-12-06_20-35-34.jpg" alt="Student Exams tab showing completed exams and results" width="320">

#### Chats

<img src="phots/photo_10_2026-12-06_20-35-34.jpg" alt="Student conversation with a teacher" width="320">

#### Profile

<img src="phots/photo_11_2026-12-06_20-35-34.jpg" alt="Student Profile tab" width="320">

### Teacher tabs

#### Dashboard

<img src="phots/photo_23_2026-12-06_20-35-34.jpg" alt="Teacher Dashboard tab" width="320">

#### Lessons

<img src="phots/photo_25_2026-12-06_20-35-34.jpg" alt="Teacher Lessons tab" width="320">

#### Students

<img src="phots/photo_32_2026-12-06_20-35-34.jpg" alt="Teacher Students tab" width="320">

#### Chats

<img src="phots/photo_35_2026-12-06_20-35-34.jpg" alt="Teacher Chats tab" width="320">

#### Profile

<img src="phots/photo_36_2026-12-06_20-35-34.jpg" alt="Teacher Profile tab" width="320">

### More screens from the `phots/` folder

The gallery below includes the remaining screenshots from the project.

<table>
<tr>
<td align="center"><img src="phots/photo_2_2026-12-06_20-35-33.jpg" alt="App screenshot 2" width="150"><br><sub>Photo 2</sub></td>
<td align="center"><img src="phots/photo_4_2026-12-06_20-35-33.jpg" alt="App screenshot 4" width="150"><br><sub>Photo 4</sub></td>
<td align="center"><img src="phots/photo_5_2026-12-06_20-35-33.jpg" alt="App screenshot 5" width="150"><br><sub>Photo 5</sub></td>
<td align="center"><img src="phots/photo_6_2026-12-06_20-35-34.jpg" alt="App screenshot 6" width="150"><br><sub>Photo 6</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_8_2026-12-06_20-35-34.jpg" alt="App screenshot 8" width="150"><br><sub>Photo 8</sub></td>
<td align="center"><img src="phots/photo_9_2026-12-06_20-35-34.jpg" alt="App screenshot 9" width="150"><br><sub>Photo 9</sub></td>
<td align="center"><img src="phots/photo_12_2026-12-06_20-35-34.jpg" alt="App screenshot 12" width="150"><br><sub>Photo 12</sub></td>
<td align="center"><img src="phots/photo_13_2026-12-06_20-35-34.jpg" alt="App screenshot 13" width="150"><br><sub>Photo 13</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_14_2026-12-06_20-35-34.jpg" alt="App screenshot 14" width="150"><br><sub>Photo 14</sub></td>
<td align="center"><img src="phots/photo_15_2026-12-06_20-35-34.jpg" alt="App screenshot 15" width="150"><br><sub>Photo 15</sub></td>
<td align="center"><img src="phots/photo_16_2026-12-06_20-35-34.jpg" alt="App screenshot 16" width="150"><br><sub>Photo 16</sub></td>
<td align="center"><img src="phots/photo_17_2026-12-06_20-35-34.jpg" alt="App screenshot 17" width="150"><br><sub>Photo 17</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_18_2026-12-06_20-35-34.jpg" alt="App screenshot 18" width="150"><br><sub>Photo 18</sub></td>
<td align="center"><img src="phots/photo_19_2026-12-06_20-35-34.jpg" alt="App screenshot 19" width="150"><br><sub>Photo 19</sub></td>
<td align="center"><img src="phots/photo_20_2026-12-06_20-35-34.jpg" alt="App screenshot 20" width="150"><br><sub>Photo 20</sub></td>
<td align="center"><img src="phots/photo_21_2026-12-06_20-35-34.jpg" alt="App screenshot 21" width="150"><br><sub>Photo 21</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_22_2026-12-06_20-35-34.jpg" alt="App screenshot 22" width="150"><br><sub>Photo 22</sub></td>
<td align="center"><img src="phots/photo_24_2026-12-06_20-35-34.jpg" alt="App screenshot 24" width="150"><br><sub>Photo 24</sub></td>
<td align="center"><img src="phots/photo_26_2026-12-06_20-35-34.jpg" alt="App screenshot 26" width="150"><br><sub>Photo 26</sub></td>
<td align="center"><img src="phots/photo_27_2026-12-06_20-35-34.jpg" alt="App screenshot 27" width="150"><br><sub>Photo 27</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_28_2026-12-06_20-35-34.jpg" alt="App screenshot 28" width="150"><br><sub>Photo 28</sub></td>
<td align="center"><img src="phots/photo_29_2026-12-06_20-35-34.jpg" alt="App screenshot 29" width="150"><br><sub>Photo 29</sub></td>
<td align="center"><img src="phots/photo_30_2026-12-06_20-35-34.jpg" alt="App screenshot 30" width="150"><br><sub>Photo 30</sub></td>
<td align="center"><img src="phots/photo_31_2026-12-06_20-35-34.jpg" alt="App screenshot 31" width="150"><br><sub>Photo 31</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_33_2026-12-06_20-35-34.jpg" alt="App screenshot 33" width="150"><br><sub>Photo 33</sub></td>
<td align="center"><img src="phots/photo_34_2026-12-06_20-35-34.jpg" alt="App screenshot 34" width="150"><br><sub>Photo 34</sub></td>
<td align="center"><img src="phots/photo_37_2026-12-06_20-35-34.jpg" alt="App screenshot 37" width="150"><br><sub>Photo 37</sub></td>
<td align="center"><img src="phots/photo_38_2026-12-06_20-35-34.jpg" alt="App screenshot 38" width="150"><br><sub>Photo 38</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_39_2026-12-06_20-35-34.jpg" alt="App screenshot 39" width="150"><br><sub>Photo 39</sub></td>
<td align="center"><img src="phots/photo_40_2026-12-06_20-35-34.jpg" alt="App screenshot 40" width="150"><br><sub>Photo 40</sub></td>
<td align="center"><img src="phots/photo_41_2026-12-06_20-35-34.jpg" alt="App screenshot 41" width="150"><br><sub>Photo 41</sub></td>
<td align="center"><img src="phots/photo_42_2026-12-06_20-35-34.jpg" alt="App screenshot 42" width="150"><br><sub>Photo 42</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_43_2026-12-06_20-35-34.jpg" alt="App screenshot 43" width="150"><br><sub>Photo 43</sub></td>
<td align="center"><img src="phots/photo_44_2026-12-06_20-35-34.jpg" alt="App screenshot 44" width="150"><br><sub>Photo 44</sub></td>
<td align="center"><img src="phots/photo_45_2026-12-06_20-35-34.jpg" alt="App screenshot 45" width="150"><br><sub>Photo 45</sub></td>
<td align="center"><img src="phots/photo_46_2026-12-06_20-35-34.jpg" alt="App screenshot 46" width="150"><br><sub>Photo 46</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_47_2026-12-06_20-35-34.jpg" alt="App screenshot 47" width="150"><br><sub>Photo 47</sub></td>
<td align="center"><img src="phots/photo_48_2026-12-06_20-35-34.jpg" alt="App screenshot 48" width="150"><br><sub>Photo 48</sub></td>
<td align="center"><img src="phots/photo_49_2026-12-06_20-35-34.jpg" alt="App screenshot 49" width="150"><br><sub>Photo 49</sub></td>
<td align="center"><img src="phots/photo_50_2026-12-06_20-35-34.jpg" alt="App screenshot 50" width="150"><br><sub>Photo 50</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_51_2026-12-06_20-35-34.jpg" alt="App screenshot 51" width="150"><br><sub>Photo 51</sub></td>
<td align="center"><img src="phots/photo_52_2026-12-06_20-35-34.jpg" alt="App screenshot 52" width="150"><br><sub>Photo 52</sub></td>
<td align="center"><img src="phots/photo_53_2026-12-06_20-35-34.jpg" alt="App screenshot 53" width="150"><br><sub>Photo 53</sub></td>
</tr>
</table>

---

## 📄 License

Add your preferred license here (for example: MIT).
