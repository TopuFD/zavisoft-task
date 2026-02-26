import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthRepository {
  //==============================================login repo
  Future<String> login({
    required String username,
    required String password,
  }) async {
    final url = Uri.parse("https://fakestoreapi.com/auth/login");

    final res = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"username": username, "password": password}),
    );

    if (res.statusCode == 201) {
      final data = jsonDecode(res.body);
      getUserById(1);
      if (data['token'] != null) {
        return data['token'];
      } else {
        throw Exception("Token not found in response");
      }
    } else {
      throw Exception(
        "Login failed with status: ${res.statusCode}, body: ${res.body}",
      );
    }
  }


  //==============================================create user repo

    Future<Map<String, dynamic>> createUser({
    required int id,
    required String username,
    required String email,
    required String password,
  }) async {
    final url = Uri.parse("https://fakestoreapi.com/users");

    final res = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "id": id,
        "username": username,
        "email": email,
        "password": password,
      }),
    );

    if (res.statusCode == 200 || res.statusCode == 201) {
      final data = jsonDecode(res.body);
      return data;
    } else {
      throw Exception(
        "Create user failed with status: ${res.statusCode}, body: ${res.body}",
      );
    }
  }
//==============================================================get single user

    Future<Map<String, dynamic>> getUserById(int id) async {
    final url = Uri.parse("https://fakestoreapi.com/users/$id");

    final res = await http.get(url, headers: {"Content-Type": "application/json"});

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      return data;
    } else {
      throw Exception("Failed to fetch user: ${res.statusCode}, ${res.body}");
    }
  }
}
