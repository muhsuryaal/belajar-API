import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:test_pi/model/product_home_model.dart';

class ApiService {
  final String _baseUrl = "http://103.186.0.72:8090";
  static const token =
      "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJleHAiOjE3NTUxMDgzNDIsImlzcyI6ImZvb2RtYXJrZXQiLCJ1c2VyX2lkIjoiZTY5ZmM0NjgtZWQ4NC00NWFjLThjODktODU2NmYyOGM1MjJiIn0.3J7xUreb6xBNuNm23e7Mg3XaMqjFFJBDfaHlVVajIwc";

  Future<ProductHomeRespoonse?> fetchProduct() async {
    final response = await http.get(
      Uri.parse('$_baseUrl/api/v1/products?limit=38&page=1'),
      headers: {HttpHeaders.authorizationHeader: 'Bearer $token'},
    );
    if (response.statusCode == 200) {
      print('Check Response ${response.body}');
      return productHomeRespoonseFromJson(response.body);
    } else {
      throw Exception('Failed ${response.body}');
    }
  }
}
