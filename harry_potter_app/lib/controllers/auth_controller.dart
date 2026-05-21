import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../views/character_view.dart';
import '../views/login_view.dart';
import 'package:flutter/material.dart';

class AuthController extends GetxController {

  Future<void> login(
    String username,
    String password,
  ) async {

    if (username == "admin" &&
        password == "123") {

      final prefs =
          await SharedPreferences.getInstance();

      await prefs.setBool("login", true);

      Get.snackbar(
        "Success!",
        "Logged in Successfully",

        snackPosition: SnackPosition.TOP,

        backgroundColor: Colors.green,
        colorText: Colors.white,

        margin: EdgeInsets.all(10),
      );

      Get.off(() => CharacterView());

    } else {

      Get.snackbar(
        "Error",
        "Username atau Password salah",

        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> logout() async {

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.clear();

    Get.offAll(() => LoginView());

    Get.snackbar(
      "Success!",
      "Logout Successfully",

      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }
}