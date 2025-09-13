import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_project/core/networking/dio_helper.dart';
import 'package:new_project/core/networking/end_points.dart';
import 'package:new_project/models/product_model.dart';

part 'category_state.dart';

class CategoryCubit extends Cubit<CategoryState> {
  CategoryCubit() : super(CategoryInitial());
  int currentIndex = 0;
  List<String> categories = [];

  void changeIndex(int index) {
    currentIndex = index;
    emit(CategorySuccess(categories, index));
  }

  getCategoryProducts() async {
    try {
      emit(CategoryLoading());
      final Response response = await DioHelper.getRequest(
        endPoint: AppEndPoints.allCategory,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final list = List<String>.from((response.data as List));
        list.insert(0, "All");
        categories = list;
        emit(CategorySuccess(categories, currentIndex));
      }
    } on DioException {
      emit(CategoryFailure());
    } catch (e) {
      emit(CategoryFailure());
    }
  }

}
