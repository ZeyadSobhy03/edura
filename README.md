<div align="center">
  <img src="assets/images/logo.png" alt="Edura app icon" width="112">
  <h1>EDURA</h1>
  <p><strong>Learning and teaching, in one place.</strong></p>
  <p>A bilingual education app with dedicated experiences for students and teachers.</p>
  <p>
    <img src="https://img.shields.io/badge/Flutter-Dart-02569B?logo=flutter&logoColor=white" alt="Built with Flutter">
    <img src="https://img.shields.io/badge/Languages-English%20%7C%20Arabic-2563EB" alt="English and Arabic">
    <img src="https://img.shields.io/badge/Roles-Student%20%7C%20Teacher-7C3AED" alt="Student and Teacher roles">
    <img src="https://img.shields.io/badge/Screens-53-0F9D8A" alt="53 app screenshots">
  </p>
  <p>
    <a href="#-overview">Overview</a> ·
    <a href="#-features">Features</a> ·
    <a href="#-roles-and-tabs">Roles</a> ·
    <a href="#-tech-stack">Tech Stack</a> ·
    <a href="#-project-structure">Structure</a> ·
    <a href="#-screenshots">Screenshots</a>
  </p>
</div>

---

## 🎯 Overview

Edura helps schools and instructors run teaching and learning through one simple digital flow:

| | Role | What they do |
|---|---|---|
| 👩‍🏫 | **Teachers** | Publish lessons, assignments, and exams |
| 👨‍🎓 | **Students** | Learn, submit work, and track their progress |
| 📊 | **Both** | Get clear insights into performance, progress, attendance, and activity |

---

## ✨ Features

### 🔐 Authentication
- Email and password login
- Google sign-in
- Role selection (Student or Teacher) at sign-in
- Password reset and email verification

### 👩‍🏫 For Teachers
- Dashboard with analytics and recent activity
- Student and class management
- Lesson and homework management
- Exam creation and results review
- Chats and profile settings

### 👨‍🎓 For Students
- Lesson browsing and progress tracking
- Homework and exam participation
- Attendance, achievements, and leaderboard
- Notifications and a personal profile

### 🌍 Localization
- Full **Arabic** and **English** support (Flutter l10n with ARB files)

### ☁️ Backend & Services
- **Supabase** for authentication and data workflows
- **Firebase** for app services such as messaging

---

## 👥 Roles and Tabs

Users choose **Student** or **Teacher** when signing in. Each role has its own tabs and tools.

### 🎓 Student

| Tab | What you can do |
|---|---|
| **Home** | See learning stats, announcements, recent lessons, and shortcuts to lessons, exams, chats, and the schedule |
| **Lessons** | Browse lesson videos and materials and follow your progress |
| **Exams** | Browse exams by status (available, upcoming, completed, closed), take available exams, and review results |
| **Chats** | Message teachers and read conversations |
| **Profile** | Review progress and open schedule, homework, achievements, attendance, notes, and account settings |

### 🧑‍🏫 Teacher

| Tab | What you can do |
|---|---|
| **Dashboard** | Review class and activity summaries, recent updates, and quick actions such as adding a lesson or creating an exam |
| **Lessons** | Create and manage lessons, upload videos and PDFs, add homework, and record attendance |
| **Students** | Search the roster and review grades, attendance, and progress |
| **Chats** | Communicate with students |
| **Profile** | Manage teacher details, subjects and classes, payments, analytics, settings, and exam results |

---

## 🏗️ Tech Stack

| Area | Technology |
|---|---|
| Framework | Flutter (Dart) |
| State management | `flutter_bloc` (Cubit / BLoC) |
| Dependency injection | `get_it` + `injectable` |
| Backend and auth | `supabase_flutter` |
| Cloud services | `firebase_core`, `firebase_messaging` |
| Networking | `dio` |
| Local storage | `hive_ce` |
| Media and files | `video_player`, `chewie`, `file_picker`, `image_picker` |
| Charts and UI utilities | `fl_chart`, `flutter_screenutil`, and more |

---

## 📁 Project Structure

```text
lib/
  core/                # shared infrastructure: DI, resources, helpers, errors, localization helpers
  l10n/                # localization ARB files + generated localization classes
  presentation/        # feature modules (auth, student, teacher) with UI / view-model / data layers
  config/              # global app configuration (theme, etc.)
  edura_app.dart       # root widget and app-level setup
  main.dart            # entry point: Firebase, Supabase, Hive, DI initialization
```

- `core/` holds reusable building blocks shared across features.
- `presentation/` is organized by feature and role (student / teacher).
- Most features follow the same flow: **view → view model (Cubit) → data sources / repositories**.

---

## 🖼️ Screenshots

Two role-based workspaces, followed by the full gallery of all 53 screens. Edura supports English and Arabic; these captures show the Arabic interface.

### 🎓 Student experience

<table>
  <tr>
    <td align="center" width="50%"><strong>Home</strong><br><sub>Learning overview and recent activity</sub><br><br><img src="phots/photo_1_2026-12-06_20-35-33.jpg" alt="Student Home tab" width="220"></td>
    <td align="center" width="50%"><strong>Lessons</strong><br><sub>Browse lessons and learning materials</sub><br><br><img src="phots/photo_3_2026-12-06_20-35-33.jpg" alt="Student Lessons tab" width="220"></td>
  </tr>
  <tr>
    <td align="center"><strong>Exams</strong><br><sub>Track exam status and results</sub><br><br><img src="phots/photo_7_2026-12-06_20-35-34.jpg" alt="Student Exams tab showing completed exams and results" width="220"></td>
    <td align="center"><strong>Chats</strong><br><sub>Keep in touch with teachers</sub><br><br><img src="phots/photo_10_2026-12-06_20-35-34.jpg" alt="Student conversation with a teacher" width="220"></td>
  </tr>
  <tr>
    <td align="center"><strong>Profile</strong><br><sub>Personal progress and student tools</sub><br><br><img src="phots/photo_11_2026-12-06_20-35-34.jpg" alt="Student Profile tab" width="220"></td>
    <td></td>
  </tr>
</table>

### 🧑‍🏫 Teacher experience

<table>
  <tr>
    <td align="center" width="50%"><strong>Dashboard</strong><br><sub>Class insights and quick actions</sub><br><br><img src="phots/photo_23_2026-12-06_20-35-34.jpg" alt="Teacher Dashboard tab" width="220"></td>
    <td align="center" width="50%"><strong>Lessons</strong><br><sub>Publish lessons and manage homework</sub><br><br><img src="phots/photo_25_2026-12-06_20-35-34.jpg" alt="Teacher Lessons tab" width="220"></td>
  </tr>
  <tr>
    <td align="center"><strong>Students</strong><br><sub>Review roster and learner progress</sub><br><br><img src="phots/photo_32_2026-12-06_20-35-34.jpg" alt="Teacher Students tab" width="220"></td>
    <td align="center"><strong>Chats</strong><br><sub>Communicate with students</sub><br><br><img src="phots/photo_35_2026-12-06_20-35-34.jpg" alt="Teacher Chats tab" width="220"></td>
  </tr>
  <tr>
    <td align="center"><strong>Profile</strong><br><sub>Teaching details and account tools</sub><br><br><img src="phots/photo_36_2026-12-06_20-35-34.jpg" alt="Teacher Profile tab" width="220"></td>
    <td></td>
  </tr>
</table>

### 🗂️ Full app gallery

<details>
<summary><strong>Show all additional screens</strong></summary>

<br>

<table>
<tr>
<td align="center"><img src="phots/photo_2_2026-12-06_20-35-33.jpg" alt="Home · announcements" width="150"><br><sub>Home · announcements</sub></td>
<td align="center"><img src="phots/photo_4_2026-12-06_20-35-33.jpg" alt="Lesson · overview" width="150"><br><sub>Lesson · overview</sub></td>
<td align="center"><img src="phots/photo_5_2026-12-06_20-35-33.jpg" alt="Lesson · materials" width="150"><br><sub>Lesson · materials</sub></td>
<td align="center"><img src="phots/photo_6_2026-12-06_20-35-34.jpg" alt="Exams · available" width="150"><br><sub>Exams · available</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_8_2026-12-06_20-35-34.jpg" alt="Exams · locked" width="150"><br><sub>Exams · locked</sub></td>
<td align="center"><img src="phots/photo_9_2026-12-06_20-35-34.jpg" alt="Exams · locked" width="150"><br><sub>Exams · locked</sub></td>
<td align="center"><img src="phots/photo_12_2026-12-06_20-35-34.jpg" alt="Student · leaderboard" width="150"><br><sub>Student · leaderboard</sub></td>
<td align="center"><img src="phots/photo_13_2026-12-06_20-35-34.jpg" alt="Student · schedule" width="150"><br><sub>Student · schedule</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_14_2026-12-06_20-35-34.jpg" alt="Student · achievements" width="150"><br><sub>Student · achievements</sub></td>
<td align="center"><img src="phots/photo_15_2026-12-06_20-35-34.jpg" alt="Student · profile menu" width="150"><br><sub>Student · profile menu</sub></td>
<td align="center"><img src="phots/photo_16_2026-12-06_20-35-34.jpg" alt="Student · notes" width="150"><br><sub>Student · notes</sub></td>
<td align="center"><img src="phots/photo_17_2026-12-06_20-35-34.jpg" alt="Student · attendance" width="150"><br><sub>Student · attendance</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_18_2026-12-06_20-35-34.jpg" alt="Student · account settings" width="150"><br><sub>Student · account settings</sub></td>
<td align="center"><img src="phots/photo_19_2026-12-06_20-35-34.jpg" alt="Help center" width="150"><br><sub>Help center</sub></td>
<td align="center"><img src="phots/photo_20_2026-12-06_20-35-34.jpg" alt="Teacher · announcements" width="150"><br><sub>Teacher · announcements</sub></td>
<td align="center"><img src="phots/photo_21_2026-12-06_20-35-34.jpg" alt="Student · notifications" width="150"><br><sub>Student · notifications</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_22_2026-12-06_20-35-34.jpg" alt="Student · profile tools" width="150"><br><sub>Student · profile tools</sub></td>
<td align="center"><img src="phots/photo_24_2026-12-06_20-35-34.jpg" alt="Teacher · dashboard activity" width="150"><br><sub>Teacher · dashboard activity</sub></td>
<td align="center"><img src="phots/photo_26_2026-12-06_20-35-34.jpg" alt="Lesson · attendance roster" width="150"><br><sub>Lesson · attendance roster</sub></td>
<td align="center"><img src="phots/photo_27_2026-12-06_20-35-34.jpg" alt="Lesson creation · options" width="150"><br><sub>Lesson creation · options</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_28_2026-12-06_20-35-34.jpg" alt="Create lesson · details" width="150"><br><sub>Create lesson · details</sub></td>
<td align="center"><img src="phots/photo_29_2026-12-06_20-35-34.jpg" alt="Create lesson · video" width="150"><br><sub>Create lesson · video</sub></td>
<td align="center"><img src="phots/photo_30_2026-12-06_20-35-34.jpg" alt="Create lesson · PDFs" width="150"><br><sub>Create lesson · PDFs</sub></td>
<td align="center"><img src="phots/photo_31_2026-12-06_20-35-34.jpg" alt="Create homework" width="150"><br><sub>Create homework</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_33_2026-12-06_20-35-34.jpg" alt="Student details · progress" width="150"><br><sub>Student details · progress</sub></td>
<td align="center"><img src="phots/photo_34_2026-12-06_20-35-34.jpg" alt="Student details · attendance" width="150"><br><sub>Student details · attendance</sub></td>
<td align="center"><img src="phots/photo_37_2026-12-06_20-35-34.jpg" alt="Teacher analytics · overview" width="150"><br><sub>Teacher analytics · overview</sub></td>
<td align="center"><img src="phots/photo_38_2026-12-06_20-35-34.jpg" alt="Analytics · revenue" width="150"><br><sub>Analytics · revenue</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_39_2026-12-06_20-35-34.jpg" alt="Analytics · exam performance" width="150"><br><sub>Analytics · exam performance</sub></td>
<td align="center"><img src="phots/photo_40_2026-12-06_20-35-34.jpg" alt="Teacher · settings" width="150"><br><sub>Teacher · settings</sub></td>
<td align="center"><img src="phots/photo_41_2026-12-06_20-35-34.jpg" alt="Edit teacher profile" width="150"><br><sub>Edit teacher profile</sub></td>
<td align="center"><img src="phots/photo_42_2026-12-06_20-35-34.jpg" alt="Teacher · subjects &amp; classes" width="150"><br><sub>Teacher · subjects &amp; classes</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_43_2026-12-06_20-35-34.jpg" alt="Manage classes" width="150"><br><sub>Manage classes</sub></td>
<td align="center"><img src="phots/photo_44_2026-12-06_20-35-34.jpg" alt="Teacher · pricing" width="150"><br><sub>Teacher · pricing</sub></td>
<td align="center"><img src="phots/photo_45_2026-12-06_20-35-34.jpg" alt="Teacher · pricing" width="150"><br><sub>Teacher · pricing</sub></td>
<td align="center"><img src="phots/photo_46_2026-12-06_20-35-34.jpg" alt="Attendance report" width="150"><br><sub>Attendance report</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_47_2026-12-06_20-35-34.jpg" alt="Class schedules" width="150"><br><sub>Class schedules</sub></td>
<td align="center"><img src="phots/photo_48_2026-12-06_20-35-34.jpg" alt="Homework list" width="150"><br><sub>Homework list</sub></td>
<td align="center"><img src="phots/photo_49_2026-12-06_20-35-34.jpg" alt="Student · settings" width="150"><br><sub>Student · settings</sub></td>
<td align="center"><img src="phots/photo_50_2026-12-06_20-35-34.jpg" alt="Student · support settings" width="150"><br><sub>Student · support settings</sub></td>
</tr>
<tr>
<td align="center"><img src="phots/photo_51_2026-12-06_20-35-34.jpg" alt="Sign in · choose role" width="150"><br><sub>Sign in · choose role</sub></td>
<td align="center"><img src="phots/photo_52_2026-12-06_20-35-34.jpg" alt="Password reset" width="150"><br><sub>Password reset</sub></td>
<td align="center"><img src="phots/photo_53_2026-12-06_20-35-34.jpg" alt="Email verification" width="150"><br><sub>Email verification</sub></td>
<td></td>
</tr>
</table>

</details>

---

## 📄 License

Add your preferred license here (for example: MIT).
