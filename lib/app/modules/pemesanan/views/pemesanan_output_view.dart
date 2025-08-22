import 'package:allya_getx/app/modules/pemesanan/controllers/pemesanan_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PemesananOutputView extends StatelessWidget {
  final PemesananController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ringkasan Pesanan')),
      body: Obx(() {
        return Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Nama Pemesan: ${controller.nameController.text}'),
              SizedBox(height: 10),
              Text('Total Harga: Rp${controller.totalHarga.value}'),
              Text('Diskon: Rp${controller.diskon.value}'),
              Divider(),
              Text(
                'Total Bayar: Rp${controller.totalBayar.value}',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Get.back();
                },
                child: Text('Kembali'),
              )
            ],
          ),
        );
      }),
    );
  }
}
