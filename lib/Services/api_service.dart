import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../models/joke.dart';

class ApiService {
  final String baseUrl = 'https://api.chucknorris.io/jokes';

  Future<Joke> fetchRandomJoke() async {
    final response = await http.get(Uri.parse('$baseUrl/random'));

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return Joke.fromJson(jsonData);
    } else {
      throw Exception('Error al obtener la broma');
    }
  }
}
