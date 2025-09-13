import 'package:dio/dio.dart';
import 'package:new_project/core/networking/end_points.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioHelper {
  static Dio? dio;

  static initDio() {
    dio ??= Dio(
      BaseOptions(
        baseUrl: AppEndPoints.baseUrl,
        receiveDataWhenStatusError: true,
      ),
    );
    dio!.interceptors.add(PrettyDioLogger());
  }

  static postRequest({
    required String endPoint,
    Map<String, dynamic>? data,
  }) async {
    try {
      Response response = await dio!.post(endPoint, data: data);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  static getRequest({required String endPoint}) async {
    try {
      Response response = await dio!.get(endPoint);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  static putRequest({required String endPoint}) async {
    try {
      Response response = await dio!.put(endPoint);
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
