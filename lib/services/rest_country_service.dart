import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/rest_country_model.dart';

/// Servicio para consumir la API REST RestCountries.
class RestCountryService {
  static const String _baseUrl = 'https://restcountries.com/v3.1';

  Future<List<RestCountry>> getCountries() async {
    final uri = Uri.parse(
      '$_baseUrl/all?fields=name,capital,currencies,cca2',
    );
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('REST API error: ${response.statusCode}');
    }

    final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
    return data
        .map((e) => RestCountry.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
