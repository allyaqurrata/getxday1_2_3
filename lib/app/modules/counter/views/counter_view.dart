import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/counter_controller.dart';

class CounterView extends GetView<CounterController> {
  CounterView({super.key});

  final CounterController c = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CounterView'),
        centerTitle: true,
      ),
      body: Center(
        child: Obx(() => Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'N:',
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 8),
                Text(
                  '${c.count.value}',
                  style: TextStyle(
                    fontSize: c.fontSize.value,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      onPressed: c.decrement,
                      child: const Icon(Icons.remove),
                    ),
                    const SizedBox(width: 20),
                    ElevatedButton(
                      onPressed: c.increment,
                      child: const Icon(Icons.add),
                    ),
                  ],
                ),
              ],
            )),
      ),
    );
  }
}
