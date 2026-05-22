import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/spell_model.dart';
import '../models/house_model.dart';

class ApiService {
  static const String spellsUrl =
      'https://potterapi-fedeperin.vercel.app/en/spells';

  static const String housesUrl =
      'https://potterapi-fedeperin.vercel.app/en/houses';

  Future<List<SpellModel>> getSpells() async {
    final response = await http.get(Uri.parse(spellsUrl));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((item) => SpellModel.fromJson(item)).toList();
    }

    throw Exception('Failed to load spells');
  }

  Future<List<HouseModel>> getHouses() async {
    final response = await http.get(Uri.parse(housesUrl));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((item) => HouseModel.fromJson(item)).toList();
    }

    throw Exception('Failed to load houses');
  }
}
