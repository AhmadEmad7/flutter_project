import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:new_project/core/networking/dio_helper.dart';
import 'package:new_project/core/networking/end_points.dart';
import 'package:new_project/models/product_model.dart';

import '../category_cubit/category_cubit.dart';
part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  ProductCubit() : super(ProductInitial());
  getProducts() async {
    try {
      emit(ProductLoading());
      final Response response = await DioHelper.getRequest(
        endPoint: AppEndPoints.allProducts,
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final list = List<ProductModel>.from(
          (response.data as List).map((e) => ProductModel.fromJson(e)),
        );
        emit(ProductSuccess(list));
      }
    } on DioException {
      emit(ProductFailure());
    } catch (e) {
      emit(ProductFailure());
    }
  }
  updateCategoryProducts(categoryName) async {
    try {
      emit(ProductLoading());
      final Response response = await DioHelper.getRequest(
        endPoint: "${AppEndPoints.productCategory}$categoryName",
      );
      if (response.statusCode == 200) {
        final list = List<ProductModel>.from(
          (response.data as List).map((e) => ProductModel.fromJson(e)),
        );
        emit(ProductSuccess(list));
      } else {
        emit(ProductFailure());
      }
    } on DioException catch (e) {
      emit(ProductFailure());
    } catch (e) {
      emit(ProductFailure());
    }
  }

}
