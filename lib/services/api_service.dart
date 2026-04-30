import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/monster_model.dart';

class ApiService {
  static const String baseUrl = 'https://www.dnd5eapi.co';

  Future<List<MonsterModel>> getMonsters() async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/2014/monsters'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List results = data['results'];

      return results.map((item) => MonsterModel.fromJson(item)).toList();
    }

    throw Exception('Erro ao carregar monstros da API');
  }

  Future<MonsterDetail> getMonsterDetail(String index) async {
    final response = await http.get(
      Uri.parse('$baseUrl/api/2014/monsters/$index'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return MonsterDetail.fromJson(data);
    }

    throw Exception('Erro ao carregar detalhes do monstro');
  }
}