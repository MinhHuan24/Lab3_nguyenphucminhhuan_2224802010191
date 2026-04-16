import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio();

  final String baseUrl = "https://69e1045c29c070e6597c6cc6.mockapi.io/";

  Future<void> send(String endpoint, Map<String, dynamic> data) async {
    try {
      final Response = await dio.post("$baseUrl/$endpoint", data: data);
      print(Response);
    } catch (e) {
      print("Dio error: $e");
    }
  }
}