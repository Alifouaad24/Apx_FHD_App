import 'package:dio/dio.dart';

class ApiClient {
  final Dio dio;
  ApiClient(this.dio);

  factory ApiClient.create({String baseUrl = 'https://apxapi.somee.com/api/'}) {
    final dio = Dio(BaseOptions(baseUrl: baseUrl))..interceptors.add(LogInterceptor(responseBody: false));
    return ApiClient(dio);
  }
}
