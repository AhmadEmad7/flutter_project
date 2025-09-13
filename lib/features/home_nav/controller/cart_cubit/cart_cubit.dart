import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:new_project/core/networking/dio_helper.dart';
import 'package:new_project/core/networking/end_points.dart';
import 'package:new_project/models/cart_model.dart';
import 'package:new_project/models/product_model.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());

  getUserCart(id) async {
    try {
      emit(CartLoading());
      final Response response = await DioHelper.getRequest(
        endPoint: "${AppEndPoints.getUserCart}$id",
      );

      if (response.statusCode == 200) {
        final list = List<CartModel>.from(
          (response.data as List).map((e) => CartModel.fromJson(e)),
        );
        emit(CartSuccess(list));
      } else {
        emit(CartFailure(response.data.toString()));
      }
    } on DioException catch (e) {
      log("==========${e.toString()}");
      emit(CartFailure(e.toString()));
    } catch (e) {
      log("==========${e.toString()}");
      emit(CartFailure(e.toString()));
    }
  }

  addToCart() async {
    try {
      emit(AddToCartLoading());
      final Response response = await DioHelper.postRequest(
        endPoint: AppEndPoints.addToCart,
      );
      if (response.statusCode == 201) {
        emit(AddToCartSuccess());
      } else {
        emit(AddToCartFailure("Can't Add To Cart"));
      }
    } on DioException catch (e) {
      emit(AddToCartFailure(e.response!.data.toString()));
    } catch (e) {
      emit(AddToCartFailure(e.toString()));
    }
  }

  updateCart(id) async {
    try {
      emit(AddToCartLoading());
      final Response response = await DioHelper.putRequest(
        endPoint: "${AppEndPoints.addToCart}$id",
      );
      if (response.statusCode == 200) {
        emit(AddToCartSuccess());
      } else {
        emit(AddToCartFailure("Can't Update Cart"));
      }
    } on DioException catch (e) {
      emit(AddToCartFailure(e.response!.data.toString()));
    } catch (e) {
      emit(AddToCartFailure(e.toString()));
    }
  }
}
