import 'package:allya_getx/app/modules/pemesanan/controllers/pemesanan_controller.dart';
import 'package:allya_getx/app/modules/pemesanan/views/pemesanan_output_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PemesananInputView extends StatelessWidget {
  final PemesananController controller = Get.put(PemesananController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pemesanan')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: controller.nameController,
              decoration: InputDecoration(labelText: 'Nama Pemesan'),
            ),
            SizedBox(height: 20),
            Text('Pilih Makanan:', style: TextStyle(fontWeight: FontWeight.bold)),
            Obx(() {
              return Column(
                children: controller.selectedFoods.keys.map((food) {
                  return CheckboxListTile(
                    title: Text('$food (Rp${controller.foodPrices[food]})'),
                    value: controller.selectedFoods[food],
                    onChanged: (value) {
                      controller.selectedFoods[food] = value!;
                      if (!value) {
                        controller.foodQuantities[food] = 0;
                      } else if (controller.foodQuantities[food] == 0) {
                        controller.foodQuantities[food] = 1;
                      }
                      controller.calculateTotal();
                    },
                    secondary: controller.selectedFoods[food] == true
                        ? SizedBox(
                            width: 50,
                            child: TextField(
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'Qty',
                              ),
                              onChanged: (val) {
                                int qty = int.tryParse(val) ?? 0;
                                controller.foodQuantities[food] = qty;
                                controller.calculateTotal();
                              },
                              controller: TextEditingController(
                                  text: controller.foodQuantities[food] == 0
                                      ? ''
                                      : controller.foodQuantities[food].toString()),
                            ),
                          )
                        : null,
                  );
                }).toList(),
              );
            }),
            SizedBox(height: 20),
            Text('Pilih Minuman:', style: TextStyle(fontWeight: FontWeight.bold)),
            Obx(() {
              return Column(
                children: controller.selectedDrinks.keys.map((drink) {
                  return CheckboxListTile(
                    title: Text('$drink (Rp${controller.drinkPrices[drink]})'),
                    value: controller.selectedDrinks[drink],
                    onChanged: (value) {
                      controller.selectedDrinks[drink] = value!;
                      if (!value) {
                        controller.drinkQuantities[drink] = 0;
                      } else if (controller.drinkQuantities[drink] == 0) {
                        controller.drinkQuantities[drink] = 1;
                      }
                      controller.calculateTotal();
                    },
                    secondary: controller.selectedDrinks[drink] == true
                        ? SizedBox(
                            width: 50,
                            child: TextField(
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                labelText: 'Qty',
                              ),
                              onChanged: (val) {
                                int qty = int.tryParse(val) ?? 0;
                                controller.drinkQuantities[drink] = qty;
                                controller.calculateTotal();
                              },
                              controller: TextEditingController(
                                  text: controller.drinkQuantities[drink] == 0
                                      ? ''
                                      : controller.drinkQuantities[drink].toString()),
                            ),
                          )
                        : null,
                  );
                }).toList(),
              );
            }),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                controller.calculateTotal();
                Get.to(() => PemesananOutputView());
              },
              child: Text('Lihat Ringkasan Pesanan'),
            )
          ],
        ),
      ),
    );
  }
}
