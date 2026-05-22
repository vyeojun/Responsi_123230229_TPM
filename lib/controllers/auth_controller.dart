import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../routes/app_routes.dart';

class AuthController extends GetxController {
  final usernameError = RxnString();
  final passwordError = RxnString();
  final isLoading = false.obs;

  // Static NIM as password - ganti sesuai NIM kamu
  static const String NIM = '2222';

  Future<void> login(String username, String password) async {
    usernameError.value = null;
    passwordError.value = null;

    bool hasError = false;

    if (username.length < 5) {
      usernameError.value = 'Username minimal 5 karakter';
      hasError = true;
    }

    if (password != NIM) {
      passwordError.value = 'Password salah';
      hasError = true;
    }

    if (hasError) return;

    isLoading.value = true;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    await prefs.setString('username', username);

    isLoading.value = false;
    Get.offAllNamed(AppRoutes.HOME);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    await prefs.remove('username');
    Get.offAllNamed(AppRoutes.LOGIN);
  }

  Future<String> getUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('username') ?? '';
  }
}
