import 'package:dio/dio.dart';
import 'package:poc/Network/alice_Configuration.dart';
import '../Constants/ApiURL/api_constants.dart';

class ApiService {
  final Dio _dio = dioProvider.dio;

  Future<Response<dynamic>> get(String path, {Map<String, dynamic>? query}) async {
    return _dio.get(path, queryParameters: query);
  }

  Future<Response<dynamic>> post(String path, {Map<String, dynamic>? data}) async {
    return _dio.post(path, data: data);
  }

  Future<Response<dynamic>> put(String path, {Map<String, dynamic>? data}) async {
    return _dio.put(path, data: data);
  }

  Future<Response<dynamic>> delete(String path) async {
    return _dio.delete(path);
  }
}


