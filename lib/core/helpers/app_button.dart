import 'package:flutter/material.dart';
import 'package:new_project/core/helpers/app_colors.dart';
import 'package:new_project/core/helpers/app_text_styles.dart';

class AppButton extends StatelessWidget {
  AppButton({
    super.key,
    required this.onPressed,
    this.text,
    this.widget,
    this.backgroundColor,
    this.textColor,
  });
  void Function()? onPressed;
  String? text;
  Widget? widget;
  Color? backgroundColor;
  Color? textColor;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? AppColors.PrimaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        fixedSize: Size.fromHeight(60),
      ),
      onPressed: onPressed,
      child:
          widget ??
          Text(
            text ?? "",
            style: AppTextStyles.kTextStyle14MediumWhite.copyWith(
              color: textColor ?? Colors.white,
            ),
          ),
    );
  }
}
