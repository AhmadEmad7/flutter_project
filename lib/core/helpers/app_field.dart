import 'package:flutter/material.dart';
import 'package:new_project/core/helpers/app_colors.dart';
import 'package:new_project/core/helpers/app_text_styles.dart';

class AppField extends StatelessWidget {
  AppField({
    super.key,
    this.controller,
    required this.hintText,
    this.showEyeIcon = false,
    this.obscureText = false,
    this.eyeWidget,
  });
  TextEditingController? controller;
  String? hintText;
  bool showEyeIcon;
  bool obscureText;
  Widget? eyeWidget;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText,
      controller: controller,
      decoration: InputDecoration(
        suffixIcon: showEyeIcon == false ? SizedBox.shrink() : eyeWidget,
        hintStyle: AppTextStyles.kTextStyle16Grey.copyWith(
          fontWeight: FontWeight.w400,
        ),
        hintText: hintText,
        focusedBorder: OutlineInputBorder(),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.borderFieldColor),
        ),
      ),
    );
  }
}
