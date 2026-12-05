import 'package:edura/core/resources/colors/color_manger.dart';
import 'package:edura/core/widgets/custom_label.dart';
import 'package:edura/core/widgets/custom_text_formed_field.dart';
import 'package:edura/presentation/role/teacher/tabs/teacher_lessons/presentation/view/widgets/subject_selector.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../../../data/model/home_work/new_homework_model.dart';
import '../../../../../../../../l10n/app_localizations.dart';
import '../widgets/lesson_grade_selector.dart';

class HomeworkDetailsForm extends StatefulWidget {
  const HomeworkDetailsForm({
    super.key,
    required this.draft,
    required this.onNext,
  });

  final NewHomeworkModel draft;
  final VoidCallback onNext;

  @override
  State<HomeworkDetailsForm> createState() => _HomeworkDetailsFormState();
}

class _HomeworkDetailsFormState extends State<HomeworkDetailsForm> {
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _dueDateController;
  String? _selectedGradeId;
  String? _selectedGradeName;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.draft.title);
    _descriptionController = TextEditingController(
      text: widget.draft.description,
    );
    _dueDateController = TextEditingController(
      text: widget.draft.dueDate != null
          ? DateFormat('dd/MM/yyyy').format(widget.draft.dueDate!)
          : '',
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _dueDateController.dispose();
    super.dispose();
  }

  bool get _canProceed =>
      _titleController.text.trim().isNotEmpty &&
      (widget.draft.subject.isNotEmpty) &&
      _descriptionController.text.trim().isNotEmpty &&
      _dueDateController.text.trim().isNotEmpty;

  Future<void> _selectDate() async {
    final now = DateTime.now();
    final firstDate = now;
    final lastDate = DateTime(now.year + 1);

    final picked = await showDatePicker(
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: ColorManager.primary,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: ColorManager.primary,
              ),
            ),
          ),
          child: child!,
        );
      },

      context: context,
      initialDate: widget.draft.dueDate ?? now,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (picked != null) {
      setState(() {
        widget.draft.dueDate = picked;
        _dueDateController.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  void _handleNext() {
    if (!_canProceed) return;
    widget.draft
      ..title = _titleController.text.trim()
      ..description = _descriptionController.text.trim()
      ..subject = widget.draft.subject
      ..gradeId = _selectedGradeId!
      ..grade = _selectedGradeName!;
    widget.onNext();
  }

  @override
  Widget build(BuildContext context) {
    final l10 = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomLabel(label: l10.homeworkTitle, fontSize: 14),
        CustomTextFormedField(
          controller: _titleController,
          onChanged: (_) => setState(() {}),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return l10.homeworkTitleRequired;
            }
            return null;
          },
          hintText: l10.enterHomeworkTitle,
        ),
        const SizedBox(height: 20),
        CustomLabel(label: l10.subject, fontSize: 14),
        SubjectSelector(
          onChanged: (subject) {
            setState(() {
              widget.draft.subject = subject;
            });
          },
          selectedSubject: widget.draft.subject,
        ),
        const SizedBox(height: 20),
        CustomLabel(label: l10.grade, fontSize: 14),
        const SizedBox(height: 20),
        LessonGradeSelector(
          forTeacher: true,
          selectedGradeId: _selectedGradeId,
          onChanged: (grade) => setState(() {
            _selectedGradeId = grade.id;
            _selectedGradeName = grade.name;
          }),
        ),
        const SizedBox(height: 20),
        CustomLabel(label: l10.description, fontSize: 14),
        CustomTextFormedField(
          onChanged: (_) => setState(() {}),
          hintText: l10.descriptionHint,
          minLines: 4,

          validator: (value) {
            if (value == null || value.isEmpty) {
              return l10.descriptionRequired;
            }
            return null;
          },
          textInputAction: TextInputAction.newline,
          keyboardType: TextInputType.multiline,
          controller: _descriptionController,
        ),
        const SizedBox(height: 20),
        CustomLabel(label: l10.dueDate, fontSize: 14),
        CustomTextFormedField(
          controller: _dueDateController,
          readOnly: true,
          onTap: _selectDate,
          onChanged: (_) => setState(() {}),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return l10.dueDateRequired;
            }
            return null;
          },
          hintText: l10.dueDateHint,
          suffix: const Icon(Icons.calendar_today),
        ),
        const SizedBox(height: 30),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _canProceed ? _handleNext : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorManager.primary,
              disabledBackgroundColor: ColorManager.gray.withValues(alpha: 0.3),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              l10.nextAddAttachments,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
