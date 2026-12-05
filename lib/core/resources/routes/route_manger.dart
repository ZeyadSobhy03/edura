import 'package:edura/core/model/chat_args.dart';
import 'package:edura/core/model/student_exam_review_args.dart';
import 'package:edura/presentation/role/student/tabs/lessons/data/model/student_home_work/homework_submission_model.dart';
import 'package:edura/presentation/role/teacher/tabs/students/data/model/student_detail_model.dart';
import 'package:edura/core/widgets/chat/chat.dart';
import 'package:edura/presentation/role/student/student_main_layout.dart';
import 'package:edura/presentation/role/student/tabs/lessons/presentation/view/lessons.dart';
import 'package:edura/presentation/role/teacher/tabs/students/presentation/view/students.dart';
import 'package:edura/presentation/role/teacher/tabs/teacher_chats/presentation/view/teacher_chats.dart';
import 'package:edura/presentation/role/teacher/tabs/teacher_lessons/presentation/view/section/file_viewer_screen.dart';
import 'package:edura/presentation/role/teacher/tabs/teacher_lessons/presentation/view/teacher_lessons.dart';
import 'package:edura/presentation/role/teacher/tabs/teacher_profile/presentation/view/exam_summary/data/model/exam_summary/exam_summary.dart';
import 'package:edura/presentation/role/teacher/tabs/teacher_profile/presentation/view/exam_summary/presentation/view/student_exam_review_screen.dart';
import 'package:edura/presentation/role/teacher/tabs/teacher_profile/presentation/view/exam_summary/presentation/view/teacher_exam_results_screen.dart';
import 'package:edura/presentation/role/teacher/tabs/teacher_profile/presentation/view/teacher_profile.dart';
import 'package:edura/presentation/role/teacher/tabs/teacher_profile/presentation/view/teacher_setting/attendance_report_screen/attendance_report_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../presentation/auth/forget_password/presentation/view/forget_password.dart';
import '../../../presentation/auth/login/presentation/view/login.dart';
import '../../../presentation/auth/register/presentation/view/register.dart';
import '../../../presentation/role/student/tabs/chat/student_chats_screen.dart';
import '../../../presentation/role/student/tabs/exams/presentation/view/exam_details/exam_details.dart';
import '../../../presentation/role/student/tabs/exams/presentation/view/exam_details/section/exam_attempt_screen.dart';
import '../../../presentation/role/student/tabs/home/presentation/view/section/announcements/announcements_screen.dart';
import '../../../presentation/role/student/tabs/home/presentation/view/section/notification/student_notification_screen.dart';
import '../../../presentation/role/student/tabs/lessons/presentation/view/section/homework_screen.dart';
import '../../../presentation/role/student/tabs/lessons/presentation/view/section/lesson_details.dart';
import '../../../presentation/role/student/tabs/profile/data/model/student_notes/note_model.dart';
import '../../../presentation/role/student/tabs/profile/presentation/view/section/achievements/achievements_screen.dart';
import '../../../presentation/role/student/tabs/profile/presentation/view/section/attendance/attendance_screen.dart';
import '../../../presentation/role/student/tabs/profile/presentation/view/section/leaderboard/leaderboard_screen.dart';
import '../../../presentation/role/student/tabs/profile/presentation/view/section/notes/notes_screen.dart';
import '../../../presentation/role/student/tabs/profile/presentation/view/section/notes/section/note_editor_screen.dart';
import '../../../presentation/role/student/tabs/profile/presentation/view/section/schedule/schedule_screen.dart';
import '../../../presentation/role/student/tabs/profile/presentation/view/section/settings/sections/change_password_screen.dart';
import '../../../presentation/role/student/tabs/profile/presentation/view/section/settings/sections/contact_support_screen.dart';
import '../../../presentation/role/student/tabs/profile/presentation/view/section/settings/sections/edit_profile_screen.dart';
import '../../../presentation/role/student/tabs/profile/presentation/view/section/settings/sections/help_faq_screen.dart';
import '../../../presentation/role/student/tabs/profile/presentation/view/section/settings/sections/webview_screen.dart';
import '../../../presentation/role/student/tabs/profile/presentation/view/section/settings/settings_screen.dart';
import '../../../presentation/role/teacher/tabs/dashboard/presentation/view/section/analytics/analytics_screen.dart';
import '../../../presentation/role/teacher/tabs/dashboard/presentation/view/section/attendance/take_attendance_screen.dart';
import '../../../presentation/role/teacher/tabs/dashboard/presentation/view/section/exams/question_builder_screen.dart';
import '../../../presentation/role/teacher/tabs/dashboard/presentation/view/section/notification/teacher_notification.dart';
import '../../../presentation/role/teacher/tabs/students/presentation/view/section/student_details.dart';
import '../../../presentation/role/teacher/tabs/teacher_chats/data/data_source/chats_supabase_data_source.dart';
import '../../../presentation/role/teacher/tabs/teacher_chats/data/repositories/chats_repositories_imp.dart';
import '../../../presentation/role/teacher/tabs/teacher_chats/domain/use_case/chats_use_case.dart';
import '../../../presentation/role/teacher/tabs/teacher_chats/presentation/view_model/chats_view_model.dart';
import '../../../presentation/role/teacher/tabs/teacher_lessons/data/model/home_work/new_homework_model.dart';
import '../../../presentation/role/teacher/tabs/teacher_lessons/presentation/view/section/add_new_lesson_screen.dart';
import '../../../presentation/role/teacher/tabs/teacher_lessons/presentation/view/section/create_homework_screen.dart';
import '../../../presentation/role/teacher/tabs/teacher_lessons/presentation/view/section/edit_lesson_screen.dart';
import '../../../presentation/role/teacher/tabs/teacher_lessons/presentation/view/section/homework_submissions_screen.dart';
import '../../../presentation/role/teacher/tabs/teacher_lessons/presentation/view/section/review_homework_screen.dart';
import '../../../presentation/role/teacher/tabs/teacher_lessons/presentation/view/section/teacher_homework_screen.dart';
import '../../../presentation/role/teacher/tabs/teacher_profile/presentation/view/class_schedules/presentation/view/class_schedules_screen.dart';
import '../../../presentation/role/teacher/tabs/teacher_profile/presentation/view/exam_summary/presentation/view/exam_students_results_screen.dart';
import '../../../presentation/role/teacher/tabs/teacher_profile/presentation/view/teacher_edit_profile/teacher_edit_profile_screen.dart';
import '../../../presentation/role/teacher/tabs/teacher_profile/presentation/view/teacher_grades/presentation/view/teacher_grades_screen.dart';
import '../../../presentation/role/teacher/tabs/teacher_profile/presentation/view/teacher_setting/payment/presentation/view/payment_screen.dart';
import '../../../presentation/role/teacher/tabs/teacher_profile/presentation/view/teacher_setting/subjects_classes/presentation/view/subjects_classes_screen.dart';
import '../../../presentation/role/teacher/tabs/teacher_profile/presentation/view/teacher_setting/teacher_setting_screen.dart';
import '../../../presentation/role/teacher/teacher_main_layout.dart';
import '../../../presentation/splash_screen/splash_screen.dart';
import '../../model/edit_profile_arguments.dart';
import '../../model/exam_model.dart';
import '../../model/file_viewer_arguments.dart';
import '../../model/lesson_model.dart';
import '../../../presentation/role/teacher/tabs/teacher_profile/data/model/teacher_profile_model.dart';
import '../../model/web_view_arguments.dart';

class RouteManger {
  static const String initialRoute = '/';
  static const String eduraAppRoute = '/eduraApp';
  static const String registerRoute = '/register';
  static const String forgetPasswordRoute = '/forgetPassword';
  static const String loginRoute = '/login';
  static const String splashRoute = '/splashScreen';
  static const String studentMainLayoutRoute = '/studentMainLayout';
  static const String studentNotificationScreen = '/studentNotificationScreen';
  static const String lessonDetails = '/lessonDetails';
  static const String homeWorkScreen = '/homeWorkScreen';
  static const String lessonsScreen = '/lessonsScreen';
  static const String announcementsScreen = '/announcementsScreen';
  static const String examDetailsScreen = '/examDetailsScreen';
  static const String examAttemptScreen = '/examAttemptScreen';
  static const String leaderboardScreen = "/leaderboardScreen";
  static const String scheduleScreen = "/scheduleScreen";
  static const String achievementScreen = "/achievementScreen";
  static const String notesScreen = '/notesScreen';
  static const String attendanceScreen = '/attendanceScreen';
  static const String changePasswordScreen = '/changePasswordScreen';
  static const String editProfileScreen = '/editProfileScreen';
  static const String webViewScreen = '/webViewScreen';
  static const String getSupportScreen = '/getSupportScreen';
  static const String helpAndFaqScreen = '/helpAndFaqScreen';
  static const String settingsScreen = '/settingsScreen';
  static const String teacherMainLayoutRoute = '/teacherMainLayout';
  static const String teacherNotificationScreen = '/teacherNotificationScreen';
  static const String teacherStudentsScreen = '/teacherStudentsScreen';
  static const String teacherLessonsScreen = '/teacherLessonsScreen';
  static const String teacherChatsScreen = '/teacherChatsScreen';
  static const String takeAttendanceScreen = '/takeAttendanceScreen';
  static const String noteEditorScreen = '/noteEditorScreen';
  static const String teacherProfileScreen = '/teacherProfileScreen';
  static const String analyticsScreen = '/analyticsScreen';
  static const String addNewLessonScreen = '/addNewLessonScreen';
  static const String questionBuilderScreen = '/questionBuilderScreen';
  static const String studentDetailsScreen = '/studentDetailsScreen';
  static const String editLessonScreen = '/editLessonScreen';
  static const String reviewHomeworkScreen = '/reviewHomeworkScreen';
  static const String teacherHomeworkScreen = '/teacherHomeworkScreen';
  static const String studentChatsScreen = '/studentChatsScreen';
  static const String chat = '/chat';
  static const String teacherEditProfileScreen = '/teacherEditProfileScreen';
  static const String teacherSettingsScreen = '/teacherSettingsScreen';
  static const String teacherProfileEditScreen = '/teacherProfileEditScreen';
  static const String teacherGradesScreen = '/teacherGradesScreen';
  static const String subjectsClassesScreen = '/subjectsClassesScreen';
  static const String paymentScreen = '/paymentScreen';
  static const String fileViewerScreen = '/fileViewerScreen';
  static const String scheduleClassScreen = '/scheduleClassScreen';

  static const String attendanceForAllClasses = '/attendanceForAllClasses';
  static const String createHomeworkScreen = '/createHomeworkScreen';
  static const String homeworkSubmissionsScreen = '/homeworkSubmissionsScreen';
  static const String teacherExamResultsScreen = '/teacherExamResultsScreen';
  static const String examStudentsResultsScreen = '/examStudentsResultsScreen';
  static const String studentExamReviewScreen = '/studentExamReviewScreen';

  static Route router(RouteSettings settings) {
    switch (settings.name) {
      case registerRoute:
        return MaterialPageRoute(
          builder: (context) {
            return const Register();
          },
        );

      case forgetPasswordRoute:
        return MaterialPageRoute(
          builder: (context) {
            return const ForgetPassword();
          },
        );
      case noteEditorScreen:
        final existingNote = settings.arguments as NoteModel?;
        return MaterialPageRoute(
          builder: (context) => NoteEditorScreen(existingNote: existingNote),
        );
      case homeWorkScreen:
        final lessonId = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (context) => HomeworkScreen(lessonId: lessonId),
        );
      case fileViewerScreen:
        final args = settings.arguments as FileViewerArguments;
        return MaterialPageRoute(
          builder: (context) {
            return FileViewerScreen(args: args);
          },
        );
      case loginRoute:
        return MaterialPageRoute(
          builder: (context) {
            return const Login();
          },
        );

      case scheduleClassScreen:
        return MaterialPageRoute(
          builder: (context) {
            return const ScheduleClassScreen();
          },
        );
      case splashRoute:
        return MaterialPageRoute(
          builder: (context) {
            return const SplashScreen();
          },
        );

      case teacherExamResultsScreen:
        return MaterialPageRoute(
          builder: (context) => TeacherExamResultsScreen(),
        );

      case examStudentsResultsScreen:
        final exam = settings.arguments as ExamSummaryModel;
        return MaterialPageRoute(
          builder: (context) => ExamStudentsResultsScreen(exam: exam),
        );

      case studentExamReviewScreen:
        final args = settings.arguments as StudentExamReviewArgs;
        return MaterialPageRoute(
          builder: (context) => StudentExamReviewScreen(args: args),
        );
      case notesScreen:
        return MaterialPageRoute(builder: (context) => const NotesScreen());
      case studentMainLayoutRoute:
        final initialIndex = settings.arguments as int? ?? 0;
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => StudentMainLayout(initialIndex: initialIndex),
        );

      case teacherGradesScreen:
        return MaterialPageRoute(
          builder: (context) {
            return const TeacherGradesScreen();
          },
        );

      case studentDetailsScreen:
        final student = settings.arguments as StudentModel;
        return MaterialPageRoute(
          builder: (context) => StudentDetails(student: student),
        );

      case attendanceForAllClasses:
        return MaterialPageRoute(
          builder: (context) {
            return const AttendanceReportScreen();
          },
        );

      case chat:
        return MaterialPageRoute(
          builder: (context) {
            final chatArgs = settings.arguments as ChatArgs;
            return BlocProvider(
              create: (_) => MessagesCubit(
                chatsUseCase: ChatsUseCase(
                  repositories: ChatsRepositoriesImp(
                    remoteDataSource: ChatsSupabaseDataSource(),
                  ),
                ),
              )..getMessages(chatArgs.conversationId),
              child: Chat(chat: chatArgs),
            );
          },
        );
      case subjectsClassesScreen:
        return MaterialPageRoute(
          builder: (context) {
            return const SubjectsClassesScreen();
          },
        );
      case teacherEditProfileScreen:
        return MaterialPageRoute(
          builder: (context) {
            final teacher = settings.arguments as TeacherProfileModel;
            return TeacherEditProfileScreen(teacher: teacher);
          },
        );
      case homeworkSubmissionsScreen:
        return MaterialPageRoute(
          builder: (context) {
            final homework = settings.arguments as NewHomeworkModel;
            return HomeworkSubmissionsScreen(homework: homework);
          },
        );
      case createHomeworkScreen:
        final lessonId = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (context) {
            return CreateHomeworkScreen(lessonId: lessonId);
          },
        );

      case teacherMainLayoutRoute:
        final initialIndex = settings.arguments as int? ?? 0;
        return MaterialPageRoute(
          settings: settings,
          builder: (context) => TeacherMainLayout(initialIndex: initialIndex),
        );

      case paymentScreen:
        return MaterialPageRoute(
          builder: (context) {
            return const PaymentScreen();
          },
        );

      case studentNotificationScreen:
        return MaterialPageRoute(
          builder: (context) => const StudentNotificationScreen(),
        );

      case lessonDetails:
        final lesson = settings.arguments as LessonModel;
        return MaterialPageRoute(
          builder: (context) => LessonDetails(lesson: lesson),
        );

      case studentChatsScreen:
        return MaterialPageRoute(
          builder: (context) => const StudentChatsScreen(),
        );

      case takeAttendanceScreen:
        final lesson = settings.arguments as LessonModel;
        return MaterialPageRoute(
          builder: (context) => TakeAttendanceScreen(lesson: lesson),
        );

      case lessonsScreen:
        return MaterialPageRoute(builder: (context) => Lessons());

      case examAttemptScreen:
        final args = settings.arguments as ExamModel;
        return MaterialPageRoute(
          builder: (context) => ExamAttemptScreen(exam: args),
        );

      case questionBuilderScreen:
        return MaterialPageRoute(
          builder: (context) => const QuestionBuilderScreen(),
        );
      case teacherHomeworkScreen:
        final lessonId = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (context) => TeacherHomeworkScreen(lessonId: lessonId),
        );
      case announcementsScreen:
        return MaterialPageRoute(builder: (context) => AnnouncementsScreen());
      case addNewLessonScreen:
        return MaterialPageRoute(
          builder: (context) => const AddNewLessonScreen(),
        );
      case examDetailsScreen:
        return MaterialPageRoute(
          builder: (context) => ExamDetails(),
          settings: settings,
        );

      case scheduleScreen:
        return MaterialPageRoute(builder: (context) => ScheduleScreen());

      case leaderboardScreen:
        return MaterialPageRoute(builder: (context) => LeaderboardScreen());

      case achievementScreen:
        return MaterialPageRoute(builder: (context) => AchievementsScreen());
      case attendanceScreen:
        return MaterialPageRoute(
          builder: (context) => const AttendanceScreen(),
        );

      case teacherSettingsScreen:
        final teacher = settings.arguments as TeacherProfileModel;
        return MaterialPageRoute(
          builder: (context) {
            return TeacherSettingScreen(teacher: teacher);
          },
        );

      case teacherProfileEditScreen:
        return MaterialPageRoute(
          builder: (context) {
            final teacher = settings.arguments as TeacherProfileModel;
            return TeacherEditProfileScreen(teacher: teacher);
          },
        );

      case analyticsScreen:
        return MaterialPageRoute(builder: (context) => const AnalyticsScreen());

      case teacherChatsScreen:
        return MaterialPageRoute(builder: (context) => TeacherChats());

      case teacherLessonsScreen:
        return MaterialPageRoute(builder: (context) => TeacherLessons());

      case editLessonScreen:
        final lesson = settings.arguments as LessonModel;
        return MaterialPageRoute(
          builder: (context) => EditLessonScreen(lesson: lesson),
        );

      case changePasswordScreen:
        return MaterialPageRoute(builder: (context) => ChangePasswordScreen());
      case editProfileScreen:
        final args = settings.arguments as EditProfileArguments;
        final currentName = args.currentName;
        final phone = args.phone;
        return MaterialPageRoute(
          builder: (context) => EditProfileScreen(
            studentId: args.studentId,
            currentName: currentName,
            currentPhone: phone,
          ),
        );

      case teacherNotificationScreen:
        return MaterialPageRoute(builder: (context) => TeacherNotification());

      case webViewScreen:
        final args = settings.arguments as WebViewArguments;
        final title = args.title;
        final url = args.url;
        return MaterialPageRoute(
          builder: (context) => WebViewScreen(title: title, url: url),
        );

      case helpAndFaqScreen:
        return MaterialPageRoute(builder: (context) => HelpFaqScreen());

      case getSupportScreen:
        return MaterialPageRoute(builder: (context) => ContactSupportScreen());

      case teacherStudentsScreen:
        return MaterialPageRoute(builder: (context) => Students());

      case reviewHomeworkScreen:
        final submission = settings.arguments as HomeworkSubmissionModel;
        return MaterialPageRoute(
          builder: (context) => ReviewHomeworkScreen(submission: submission),
        );

      case settingsScreen:
        return MaterialPageRoute(builder: (context) => SettingsScreen());

      case teacherProfileScreen:
        return MaterialPageRoute(builder: (context) => TeacherProfile());
      default:
        return MaterialPageRoute(
          builder: (context) {
            return const Scaffold(body: Center(child: Text('No Route Found')));
          },
        );
    }
  }
}
