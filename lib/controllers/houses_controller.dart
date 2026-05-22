import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/house_model.dart';

class HousesController extends GetxController {
  final houses = <HouseModel>[].obs;
  final selectedHouse = RxnString();
  final isLoading = false.obs;
  final errorMessage = RxnString();

  static const String _houseKey = 'selected_house';
  static const String _apiUrl =
      'https://potterapi-fedeperin.vercel.app/en/houses';

  @override
  void onInit() {
    super.onInit();
    fetchHouses();
    loadSelectedHouse();
  }

  Future<void> fetchHouses() async {
    isLoading.value = true;
    errorMessage.value = null;
    try {
      final response = await http.get(Uri.parse(_apiUrl));
      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        houses.value = data.map((e) => HouseModel.fromJson(e)).toList();
      } else {
        errorMessage.value = 'Gagal memuat data houses';
      }
    } catch (e) {
      errorMessage.value = 'Error: $e';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> selectHouse(String houseName) async {
    selectedHouse.value = houseName;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_houseKey, houseName);
    Get.snackbar(
      'House Dipilih',
      'Kamu bergabung dengan $houseName!',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Future<void> loadSelectedHouse() async {
    final prefs = await SharedPreferences.getInstance();
    selectedHouse.value = prefs.getString(_houseKey);
  }

  static Future<String?> getSelectedHouseStatic() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_houseKey);
  }
}
