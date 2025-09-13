import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:new_project/core/helpers/app_assets.dart';
import 'package:new_project/core/helpers/app_button.dart';
import 'package:new_project/core/helpers/app_text_styles.dart';
import 'package:new_project/core/helpers/cache_helper.dart';
import 'package:new_project/features/auth/login/view.dart';

class LogoutSheet {
  static void show(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(10.r),
          ),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.r),
            ),
            height: MediaQuery.of(context).size.height * 0.35,
            width: 341.w,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                // spacing: 12.h,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SvgPicture.asset(AppAssets.warningSvg),
                  SizedBox(height: 12.h),
                  Text(
                    "Logout?",
                    textAlign: TextAlign.center,
                    style: AppTextStyles.kTextStyle16MediumBlack,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    "Are you sure you want to logout?",
                    textAlign: TextAlign.center,
                    style: AppTextStyles.kTextStyle14MediumWhite.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 24.h),
                  AppButton(
                    onPressed: () {
                      CacheHelper.deleteToken();
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    },
                    text: "Yes, Logout",
                    backgroundColor: Colors.red,
                  ),
                  SizedBox(height: 12.h),
                  AppButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    text: "No, Cancel",
                    backgroundColor: Colors.white,
                    textColor: Colors.black,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
