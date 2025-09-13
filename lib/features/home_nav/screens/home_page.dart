import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';
import 'package:new_project/core/helpers/app_assets.dart';
import 'package:new_project/core/helpers/app_colors.dart';
import 'package:new_project/core/helpers/app_text_styles.dart';
import 'package:new_project/features/home_nav/controller/cart_cubit/cart_cubit.dart';
import 'package:new_project/features/home_nav/controller/category_cubit/category_cubit.dart';
import 'package:new_project/features/home_nav/controller/product_cubit/product_cubit.dart';
import '../../product_details/view.dart';
part '../parts/all_categories.dart';
part '../parts/all_product_home_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ProductCubit()..getProducts()),
        BlocProvider(create: (_) => CategoryCubit()..getCategoryProducts()),
      ],
      child: Scaffold(
        appBar: AppBar(),
        backgroundColor: AppColors.scaffoldBackGroundColor,
        body: Column(
          children: [
            // SizedBox(height: 12,),
            AllCategories(),
            AllProductHomePage(),
          ],
        ),
      ),
    );
  }
}
