import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:dalel_app/core/api/end_pionts.dart';

class ApiService {
  Future login(String email, String password) async {
    final url = "${EndPionts.baseUrl}/auth/login";
    final response = await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: json.encode({"email": email, "password": password}),
    );
    return json.decode(response.body);
  }
}
