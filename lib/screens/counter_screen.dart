import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/counter_controller.dart';
import '../models/app_state.dart';
import '../widgets/counter_display.dart';
import '../widgets/status_panel.dart';
import '../widgets/control_buttons.dart';

class CounterScreen extends StatelessWidget {
  final CounterController controller = Get.put(CounterController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text('Contador - ${_getModeText()}')),
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: _showSettingsDialog,
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            // Panel de estado
            StatusPanel(),

            SizedBox(height: 30),

            // Display principal del contador
            CounterDisplay(),

            SizedBox(height: 30),

            // Selector de modo
            _buildModeSelector(),

            Spacer(),

            // Botones de control
            ControlButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildModeSelector() {
    return Obx(
      () => Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildModeButton(CounterMode.manual, 'Manual', Icons.touch_app),
            _buildModeButton(CounterMode.automatic, 'Auto', Icons.timer),
            _buildModeButton(CounterMode.target, 'Meta', Icons.flag),
          ],
        ),
      ),
    );
  }

  Widget _buildModeButton(CounterMode mode, String label, IconData icon) {
    final isSelected = controller.currentMode.value == mode;

    return GestureDetector(
      onTap: () => controller.setMode(mode),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? Colors.white : Colors.grey[600]),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[600],
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getModeText() {
    switch (controller.currentMode.value) {
      case CounterMode.manual:
        return 'Manual';
      case CounterMode.automatic:
        return 'Automático';
      case CounterMode.target:
        return 'Con Meta';
    }
  }

  void _showSettingsDialog() {
    Get.dialog(
      AlertDialog(
        title: Text('Configuración'),
        content: Obx(
          () => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (controller.currentMode.value == CounterMode.target) ...[
                Text('Meta actual: ${controller.targetValue.value}'),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () => controller.setTarget(25),
                      child: Text('25'),
                    ),
                    ElevatedButton(
                      onPressed: () => controller.setTarget(50),
                      child: Text('50'),
                    ),
                    ElevatedButton(
                      onPressed: () => controller.setTarget(100),
                      child: Text('100'),
                    ),
                  ],
                ),
                SizedBox(height: 16),
              ],

              if (controller.currentMode.value == CounterMode.automatic) ...[
                Text(
                  'Velocidad: cada ${controller.autoSpeed.value} segundo(s)',
                ),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () => controller.setAutoSpeed(1),
                      child: Text('1s'),
                    ),
                    ElevatedButton(
                      onPressed: () => controller.setAutoSpeed(2),
                      child: Text('2s'),
                    ),
                    ElevatedButton(
                      onPressed: () => controller.setAutoSpeed(3),
                      child: Text('3s'),
                    ),
                  ],
                ),
              ],

              SizedBox(height: 16),
              ElevatedButton.icon(
                onPressed: () {
                  controller.startAutoCount();
                  Get.back();
                },
                icon: Icon(Icons.play_arrow),
                label: Text('Iniciar Automático'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: Text('Cerrar')),
        ],
      ),
    );
  }
}
