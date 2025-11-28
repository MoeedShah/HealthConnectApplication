import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class AppConst {
  static void showProgress() {
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );
  }

  static void hideProgress() {
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }
  }
}

class ImageRes {
  static const String AiChatBoot = 'assets/robot-1280x720_0.jpg';
}
void showWhiteSnackbar(String title, String message) {
  Get.snackbar(
    title,
    message,
    snackPosition: SnackPosition.BOTTOM,
    backgroundColor: Colors.white,
    colorText: Colors.black,
    icon: Icon(Icons.info, color: Colors.deepPurple),
    margin: EdgeInsets.all(12),
    borderRadius: 8,
    borderColor: Colors.grey.shade300,
    borderWidth: 1,
  );
}
