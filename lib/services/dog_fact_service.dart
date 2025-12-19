import 'dart:convert';
import 'package:http/http.dart' as http;
import '../data_models/dog_fact_model.dart';

class DogFactService {
  Future<DogFact> fetchDogFacts() async {
    final url = Uri.parse('https://dog-api.kinduff.com/api/facts');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return DogFact.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load dog facts');
    }
  }