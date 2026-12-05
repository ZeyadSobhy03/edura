import 'package:material_ui/material_ui.dart';

import '../model/class_schedules.dart';

abstract class ClassSchedulesRemoteDataSource {
  Future<List<ClassSchedule>> getSchedules(String gradeId);

  Future<void> addSchedule({
    required String gradeId,
    required int dayOfWeek,
    required TimeOfDay start,
    required TimeOfDay end,
  });
  Future<void> deleteSchedule(String id);
}
