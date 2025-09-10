import 'package:flutter/material.dart';
import 'package:flutter_counter/models/app_state.dart';
import 'package:get/get.dart';
import '../controllers/counter_controller.dart';

class CounterDisplay extends StatelessWidget {
  final CounterController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        padding: EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: controller.statusColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: controller.statusColor, width: 2),
        ),
        child: Column(
          children: [
            Text(
              '${controller.counter.value}',
              style: TextStyle(
                fontSize: 84,
                fontWeight: FontWeight.bold,
                color: controller.statusColor,
              ),
            ),
            if (controller.currentMode.value == CounterMode.target) ...[
              SizedBox(height: 16),
              LinearProgressIndicator(
                value: controller.progressPercentage,
                backgroundColor: Colors.grey[300],
                valueColor: AlwaysStoppedAnimation(controller.statusColor),
                minHeight: 8,
              ),
              SizedBox(height: 8),
              Text(
                '${(controller.progressPercentage * 100).toInt()}% de ${controller.targetValue.value}',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
