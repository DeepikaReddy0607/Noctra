import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/mess_menu_model.dart';

class MessService {
  static Future<MessMenuModel> fetchMenu() async {
    final response = await http.get(
      Uri.parse("https://uniniquitous-overfranchised-ileana.ngrok-free.dev/api/mess/menu/"),
    );

    if (response.statusCode == 200) {
      return MessMenuModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Failed to load menu");
    }
  }
}