import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthController extends GetxController {
  final supabase = Supabase.instance.client;
  var isLoading = false.obs;

  Future<void> authenticate(String email, String password, bool isSignUp) async {
    try {
      isLoading.value = true;
      if (isSignUp) {
        await supabase.auth.signUp(email: email, password: password);
        Get.snackbar("Success", "Account created! Please login.");
      } else {
        await supabase.auth.signInWithPassword(email: email, password: password);
        Get.offAllNamed('/home'); // Go to dashboard
      }
    } catch (e) {
      Get.snackbar("Error", e.toString(), snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoading.value = false;
    }
  }
}