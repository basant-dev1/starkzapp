import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/user_details_model.dart';

class UserRepository {
  Future<List<Details>> fetchUsers() async {
    final uri = Uri.parse("https://randomuser.me/api/?results=20");
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
      final List<dynamic> data = jsonResponse['results'];
      return data.map((e) => Details.fromJson(e)).toList();
    } else {
      throw Exception("Failed to fetch data: ${response.statusCode}");
    }
  }
}
