import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../resources/colors/color_manger.dart';

class CustomTextFormedField extends StatelessWidget {
  const CustomTextFormedField({
    super.key,
    required this.hintText,
    this.textInputAction = TextInputAction.next,
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
    this.controller,
    this.validator,
    this.isObscure = false,
    this.suffix,
    this.onChanged,
    this.prefix,
    this.minLines = 1,
    this.fillColor = ColorManager.white,
    this.readOnly = false,
    this.initialValue,
    this.filled = false,
    this.onTap,
  });

  final String hintText;
  final TextInputAction? textInputAction;
  final int? maxLines;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool isObscure;
  final Widget? prefix;
  final int? minLines;
  final Color? fillColor;
  final String? initialValue;
  final bool filled;
  final void Function()? onTap;
  final bool readOnly;

  final Widget? suffix;
  final void Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: ColorManager.primary,

      onTap: onTap,
      initialValue: initialValue,
      minLines: minLines,
      textInputAction: textInputAction,
      onChanged: onChanged,
      readOnly: readOnly,
      style: TextStyle(fontSize: 14.sp, color: ColorManager.black),
      maxLines: minLines,

      keyboardType: keyboardType,
      controller: controller,
      validator: validator,
      obscureText: isObscure,

      decoration: InputDecoration(
        suffixIcon: suffix,

        prefixIcon: prefix,

        contentPadding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(
            color: ColorManager.gray.withValues(alpha: 0.2),
          ),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(
            color: ColorManager.gray.withValues(alpha: 0.2),
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: ColorManager.red),
        ),
        fillColor: fillColor,
        filled: filled,
        errorMaxLines: 2,

        hintText: hintText,
        hintStyle: TextStyle(fontSize: 14.sp),

        border: OutlineInputBorder(
          borderSide: BorderSide(
            color: ColorManager.gray.withValues(alpha: 0.2),
          ),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
