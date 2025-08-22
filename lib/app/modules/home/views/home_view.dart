import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HomeView'),
      ),
      body: Center(        
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Get.toNamed("/counter"),
              child: Text('Counter Page'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.toNamed("/formulir"),  
              child: Text('Formulir Page'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.toNamed("/pemesanan"),  
              child: Text('Pemesanan Page'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.toNamed("/post"),  
              child: Text('Post Page'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Get.toNamed("/album"),  
              child: Text('Album Page'),
            ),
          ],
        ),
      ),
    );
  }
}
