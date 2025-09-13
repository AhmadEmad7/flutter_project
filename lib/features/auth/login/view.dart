import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:new_project/core/helpers/app_assets.dart';
import 'package:new_project/core/helpers/app_button.dart';
import 'package:new_project/core/helpers/app_colors.dart';
import 'package:new_project/core/helpers/app_field.dart';
import 'package:new_project/core/helpers/app_text_styles.dart';
import 'package:new_project/core/helpers/cache_helper.dart';
import 'package:new_project/core/helpers/snack_bar.dart';
import 'package:new_project/features/auth/login/cubit.dart';
import 'package:new_project/features/auth/login/state.dart';
import 'package:new_project/features/home_nav/screens/home_page.dart';
import 'package:new_project/features/home_nav/view.dart';
import 'package:new_project/features/screens/home.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginCubit(),
      child: Scaffold(
        appBar: AppBar(backgroundColor: Colors.white),
        backgroundColor: AppColors.scaffoldBackGroundColor,
        body: BlocConsumer<LoginCubit, LoginStates>(
          listener: (context, state) {
            if (state is LoginFailure) {
              mySnackBar(
                msg: state.msg,
                type: AnimatedSnackBarType.error,
                context: context,
              );
            }
            if (state is LoginSuccess) {
              mySnackBar(
                msg: "LoginSuccess".tr(),
                type: AnimatedSnackBarType.success,
                context: context,
              );
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => HomeNavScreen()),
              );
            }
          },
          builder: (context, state) {
            final cubit = context.read<LoginCubit>();
            if (state is LoginLoading) {
              return Center(child: Lottie.asset(AppAssets.loadingJson));
            }
            return Padding(
              padding: const EdgeInsets.only(
                left: 24.0,
                right: 24.0,
                top: 4.0,
                bottom: 12.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    "LoginToYourAccount",
                    style: AppTextStyles.kHeadTextStyle35,
                  ).tr(),
                  SizedBox(height: 4),
                  Text("welcome", style: AppTextStyles.kTextStyle16Grey).tr(),
                  SizedBox(height: 24),
                  Text(
                    "UserName",
                    style: AppTextStyles.kTextStyle16MediumBlack,
                  ).tr(),
                  SizedBox(height: 4),
                  AppField(
                    hintText: "EnterName".tr(),
                    controller: cubit.nameController,
                  ),
                  SizedBox(height: 16),
                  Text(
                    "password",
                    style: AppTextStyles.kTextStyle16MediumBlack,
                  ).tr(),
                  SizedBox(height: 4),
                  AppField(
                    hintText: "EnterPass".tr(),
                    controller: cubit.passwordController,
                    showEyeIcon: true,
                    obscureText: cubit.obscureText,
                    eyeWidget: IconButton(
                      onPressed: () {
                        cubit.toggleEye();
                      },
                      icon: Icon(
                        cubit.obscureText
                            ? Icons.visibility_off
                            : Icons.visibility_outlined,
                      ),
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 55),
                  AppButton(
                    text: "buttonLogin".tr(),
                    onPressed: () => cubit.login(),
                  ),
                  SizedBox(height: 20),
                  SwitchListTile(
                    title: Text("changeLang").tr(),
                    value: context.locale.languageCode == "en",
                    onChanged: (value) {
                      context.setLocale(value ? Locale("en") : Locale("ar"));
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
