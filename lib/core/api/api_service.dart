import 'package:dio/dio.dart';

class ApiServices {
  final Dio dio;
  const ApiServices(this.dio);

  Future<Map<String, dynamic>> get({
    required String endPoint,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
  }) async {
    var response = await dio.get(
      endPoint,
      queryParameters: queryParameters,
      cancelToken: cancelToken,
      //    options: Options(headers: ApiConst.headers),
    );
    //   log(response.toString());
    return response.data;
  }
}
