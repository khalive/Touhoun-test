import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/user_model.dart';

// Service centralisé pour tous les appels API
class ApiService {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  // Récupère la liste des utilisateurs
  static Future<List<User>> fetchUsers() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/users'));

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return User.fromJsonList(jsonData);
      } else {
        throw Exception('Erreur de chargement: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erreur réseau: $e');
    }
  }
}