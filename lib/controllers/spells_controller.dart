import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/spell_model.dart';

class SpellsController extends GetxController {
  final spells = <SpellModel>[].obs;
  final favoriteSpells = <SpellModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = RxnString();

  static const String _favKey = 'favorite_spells';
  static const String _apiUrl =
      'https://potterapi-fedeperin.vercel.app/en/spells';

  @override
  void onInit() {
    super.onInit();
    fetchSpells();
    loadFavorites();
  }

  Future<void> fetchSpells() async {
    isLoading.value = true;
    errorMessage.value = null;
    try {
      final response = await http.get(Uri.parse(_apiUrl));
      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        spells.value = data.map((e) => SpellModel.fromJson(e)).toList();
      } else {
        errorMessage.value = 'Gagal memuat data spells';
      }
    } catch (e) {
      errorMessage.value = 'Error: $e';
    } finally {
      isLoading.value = false;
    }
  }

  bool isFavorite(SpellModel spell) {
    return favoriteSpells.any((s) => s.spell == spell.spell);
  }

  void toggleFavorite(SpellModel spell) async {
    if (isFavorite(spell)) {
      favoriteSpells.removeWhere((s) => s.spell == spell.spell);
    } else {
      favoriteSpells.add(spell);
    }
    await saveFavorites();
  }

  void removeFavorite(SpellModel spell) async {
    favoriteSpells.removeWhere((s) => s.spell == spell.spell);
    await saveFavorites();
  }

  Future<void> saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList =
        favoriteSpells.map((s) => jsonEncode(s.toJson())).toList();
    await prefs.setStringList(_favKey, jsonList);
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(_favKey) ?? [];
    favoriteSpells.value =
        jsonList.map((s) => SpellModel.fromJson(jsonDecode(s))).toList();
  }
}
