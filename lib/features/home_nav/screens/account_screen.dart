import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:new_project/core/helpers/app_assets.dart';
import 'package:new_project/core/helpers/app_text_styles.dart';
import 'package:new_project/features/sheets/logout_sheet.dart';

import '../../../core/helpers/account_items.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text(
            "Account",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
        body: Column(
      children: [

        accountMenuItem(AppAssets.ordersSvg, "My Orders"),
        Container(),
        Divider(height: 1.h,thickness: 4.h,),
        accountMenuItem(AppAssets.detailsSvg, "My Details"),
        Divider(height: 1.h),
        accountMenuItem(AppAssets.addressSvg, "Address Book"),
        Divider(height: 1.h),
        accountMenuItem(AppAssets.detailsSvg, "FAQs"),
        Divider(height: 1.h),
        accountMenuItem(AppAssets.helpSvg, "Help Center"),
        Divider(height: 1.h,thickness: 4.h,),
        GestureDetector(
          onTap: () {
            LogoutSheet.show(context);
          },
          child: Padding(
            padding:  EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
            child: Row(
              spacing: 16.w,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(AppAssets.logoutSvg),
                Text(
                  "Logout",
                  style: AppTextStyles.kTextStyle16MediumBlack.copyWith(
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    )
    );
  }
}
