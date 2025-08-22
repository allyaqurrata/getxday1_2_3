import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PemesananController extends GetxController {
  var nameController = TextEditingController();
  var date = DateTime.now().obs;

  var selectedFoods = <String, bool>{
    'Nasi Goreng': false,
    'Mie Ayam': false,
    'Sate Ayam': false,
    'Bakso': false,
    'Rendang': false,
  }.obs;

  var foodQuantities = <String, int>{
    'Nasi Goreng': 0,
    'Mie Ayam': 0,
    'Sate Ayam': 0,
    'Bakso': 0,
    'Rendang': 0,
  }.obs;

  var foodPrices = <String, int>{
    'Nasi Goreng': 15000,
    'Mie Ayam': 12000,
    'Sate Ayam': 20000,
    'Bakso': 18000,
    'Rendang': 25000,
  }.obs;

  var selectedDrinks = <String, bool>{
    'Teh Manis': false,
    'Jus Jeruk': false,
    'Air Mineral': false,
    'Kopi': false,
    'Soda': false,
  }.obs;

  var drinkQuantities = <String, int>{
    'Teh Manis': 0,
    'Jus Jeruk': 0,
    'Air Mineral': 0,
    'Kopi': 0,
    'Soda': 0,
  }.obs;

  var drinkPrices = <String, int>{
    'Teh Manis': 5000,
    'Jus Jeruk': 7000,
    'Air Mineral': 3000,
    'Kopi': 10000,
    'Soda': 8000,
  }.obs;

  var totalHarga = 0.obs;
  var diskon = 0.obs;
  var totalBayar = 0.obs;

  void calculateTotal() {
    int total = 0;

    selectedFoods.forEach((key, value) {
      if (value && foodQuantities[key]! > 0) {
        total += foodPrices[key]! * foodQuantities[key]!;
      }
    });

    selectedDrinks.forEach((key, value) {
      if (value && drinkQuantities[key]! > 0) {
        total += drinkPrices[key]! * drinkQuantities[key]!;
      }
    });

    totalHarga.value = total;

    // Diskon 10% jika total > 50000
    diskon.value = total > 50000 ? (total * 0.1).toInt() : 0;
    totalBayar.value = total - diskon.value;
  }

  void clearForm() {
    nameController.clear();
    date.value = DateTime.now();

    selectedFoods.updateAll((key, value) => false);
    foodQuantities.updateAll((key, value) => 0);

    selectedDrinks.updateAll((key, value) => false);
    drinkQuantities.updateAll((key, value) => 0);

    totalHarga.value = 0;
    diskon.value = 0;
    totalBayar.value = 0;
  }
}
