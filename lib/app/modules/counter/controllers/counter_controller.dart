import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CounterController extends GetxController {
  RxInt count = 0.obs;
  RxDouble fontSize = 50.0.obs;

  final int maxCount = 50;
  final int minCount = 0;

  final double minFontSize = 30.0;
  final double maxFontSize = 80.0;

  void increment() {
    if (count.value < maxCount) {
      count.value++;
      if (fontSize.value < maxFontSize) {
        fontSize.value += 2;
      }
    } else {
      Get.snackbar(
        'STOP',
        'Maksimal 50',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        icon: const Icon(Icons.warning, color: Colors.white),
      );
    }
  }

  void decrement() {
    if (count.value > minCount) {
      count.value--;
      if (fontSize.value > minFontSize) {
        fontSize.value -= 2;
      }
    } else {
      Get.snackbar(
        'STOP',
        'Minimal 0',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        icon: const Icon(Icons.warning, color: Colors.white),
      );
    }
  }
}
