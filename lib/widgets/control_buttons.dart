import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/counter_controller.dart';
import '../models/app_state.dart';

class ControlButtons extends StatelessWidget {
  final CounterController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              FloatingActionButton(
                onPressed: controller.currentMode.value == CounterMode.automatic
                    ? null
                    : controller.decrement,
                child: Icon(Icons.remove),
                backgroundColor: Colors.red,
                heroTag: "decrement",
              ),

              FloatingActionButton.extended(
                onPressed: controller.currentMode.value == CounterMode.automatic
                    ? null
                    : controller.increment,
                label: Text('CONTAR'),
                icon: Icon(Icons.add),
                backgroundColor: controller.statusColor,
                heroTag: "increment",
              ),
            ],
          ),

          SizedBox(height: 16),

          if (controller.currentMode.value == CounterMode.automatic) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: controller.currentState.value == AppState.counting
                      ? controller.pauseAutoCount
                      : controller.resumeAutoCount,
                  icon: Icon(
                    controller.currentState.value == AppState.counting
                        ? Icons.pause
                        : Icons.play_arrow,
                  ),
                  label: Text(
                    controller.currentState.value == AppState.counting
                        ? 'Pausar'
                        : 'Reanudar',
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: controller.stopAutoCount,
                  icon: Icon(Icons.stop),
                  label: Text('Parar'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                ),
              ],
            ),
            SizedBox(height: 8),
          ],

          ElevatedButton.icon(
            onPressed: controller.reset,
            icon: Icon(Icons.refresh),
            label: Text('Reiniciar'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
          ),
        ],
      ),
    );
  }
}
