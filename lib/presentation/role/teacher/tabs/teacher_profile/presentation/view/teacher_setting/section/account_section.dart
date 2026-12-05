import 'package:edura/presentation/role/teacher/tabs/teacher_profile/data/model/teacher_profile_model.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../../../../../core/resources/routes/route_manger.dart';
import '../../../../../../../../../l10n/app_localizations.dart';
import '../../../../../../../student/tabs/profile/presentation/view/section/settings/sections/settings_group_card.dart';
import '../../../../../../../student/tabs/profile/presentation/view/section/settings/sections/settings_section_header.dart';
import '../../../../../../../student/tabs/profile/presentation/view/section/settings/widgets/settings_tile.dart';

class AccountSection extends StatelessWidget {
  const AccountSection({super.key, required this.teacher});

  final TeacherProfileModel teacher;

  @override
  Widget build(BuildContext context) {
    final l10 = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SettingsSectionHeader(title: l10.account),
        SettingsGroupCard(
          children: [
            SettingsTile(
              icon: Icons.person_outline,
              title: l10.editProfile,
              onTap: () async {
                Navigator.pushNamed(
                  context,
                  RouteManger.teacherProfileEditScreen,
                  arguments: teacher,
                );
              },
            ),
            SettingsTile(
              icon: Icons.lock_outline,
              title: l10.changePassword,
              onTap: () {
                Navigator.pushNamed(context, RouteManger.changePasswordScreen);
              },
            ),
            SettingsTile(
              icon: Icons.school_outlined,
              title: l10.mySubjectsAndClasses,
              onTap: () {
                Navigator.pushNamed(context, RouteManger.subjectsClassesScreen);
              },
            ),
            SettingsTile(
              icon: Icons.grade_outlined,
              title: l10.myGrades,
              onTap: () {
                Navigator.pushNamed(context, RouteManger.teacherGradesScreen);
              },
            ),
            SettingsTile(
              icon: Icons.monetization_on,
              title: l10.payments,
              onTap: () {
                Navigator.pushNamed(context, RouteManger.paymentScreen);
              },
            ),
            SettingsTile(
              icon: Icons.assignment_outlined,
              title: l10.attendanceForAllClasses,
              onTap: () {
                Navigator.pushNamed(
                  context,
                  RouteManger.attendanceForAllClasses,
                );
              },
            ),
            SettingsTile(
              icon: Icons.calendar_today_outlined,
              title: l10.scheduleClasses,
              onTap: () {
                Navigator.pushNamed(context, RouteManger.scheduleClassScreen);
              },
            ),
            SettingsTile(
              icon: Icons.assignment_outlined,
              title: l10.homework,
              onTap: () {
                Navigator.pushNamed(context, RouteManger.teacherHomeworkScreen);
              },
            ),
            SettingsTile(
              icon: Icons.assignment_outlined,
              title: l10.teacherExamResults,
              onTap: () {
                Navigator.pushNamed(
                  context,
                  RouteManger.teacherExamResultsScreen,
                );
              },
            ),
          ],
        ),
      ],
    );
  }
}
