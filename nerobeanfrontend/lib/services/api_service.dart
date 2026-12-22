import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/menu_item.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:8080';

  static Future<List<MenuItemModel>> getMenu() async {
    final response = await http.get(Uri.parse('$baseUrl/api/menu'));

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      return data
          .map((item) => MenuItemModel.fromJson(item as Map<String, dynamic>))
          .toList();
    }

    throw Exception('Failed to load menu. Status code: ${response.statusCode}');
  }
}
