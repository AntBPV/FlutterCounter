import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async';
import '../models/app_state.dart';

class CounterController extends GetxController {
  // Main observables
  var counter = 0.obs;
  var targetValue = 50.obs;
  var currentState = AppState.idle.obs;
  var currentMode = CounterMode.manual.obs;
  var autoSpeed = 1.obs; //Speed in Seconds

  // Calculated States
  var sessionStartTime = DateTime.now().obs;
  var totalClicks = 0.obs;

  // Timer for auto-mode
  Timer? _autoTimer;

  bool get isCompleted => counter.value >= targetValue.value;

  double get progressPercentage =>
      (counter.value / targetValue.value).clamp(0.0, 1.0);

  String get statusMessage {
    switch (currentState.value) {
      case AppState.idle:
        return currentMode.value == CounterMode.target
            ? "Presiona + para comenzar hacia tu meta de ${targetValue.value}"
            : "Listo para contar";
      case AppState.counting:
        if (currentMode.value == CounterMode.automatic) {
          return "Contando cada ${autoSpeed.value}";
        } else if (currentMode.value == CounterMode.target) {
          int remaining = targetValue.value - counter.value;
          return remaining > 0
              ? "Faltan $remaining para alcanzar tu meta"
              : "Meta alcanzada";
        }
        return "Contando manualmente";
      case AppState.paused:
        return "Contador pausado";
      case AppState.completed:
        return "Objetivo completado. Total: ${counter.value}";
    }
  }

  Color get statusColor {
    if (isCompleted) return Colors.green;

    switch (currentState.value) {
      case AppState.idle:
        return Colors.grey;
      case AppState.counting:
        return currentMode.value == CounterMode.automatic
            ? Colors.blue
            : Colors.orange;
      case AppState.paused:
        return Colors.amber;
      case AppState.completed:
        return Colors.green;
    }
  }

  String get sessionInfo {
    Duration elapsed = DateTime.now().difference(sessionStartTime.value);
    int minutes = elapsed.inMinutes;
    int seconds = elapsed.inSeconds % 60;

    return "Sesión: ${minutes}m ${seconds}s | Clicks: ${totalClicks.value}";
  }

  void increment() {
    counter.value++;
    totalClicks.value++;
    currentState.value = AppState.counting;

    if (currentMode.value == CounterMode.target && isCompleted) {
      currentState.value = AppState.completed;
      _autoTimer?.cancel();
    }

    update(); // Notifica cambios adicionales si es necesario
  }

  void decrement() {
    if (counter.value > 0) {
      counter.value--;
      totalClicks.value++;
    }
  }

  void startAutoCount() {
    currentMode.value = CounterMode.automatic;
    currentState.value = AppState.counting;

    _autoTimer?.cancel();
    _autoTimer = Timer.periodic(Duration(seconds: autoSpeed.value), (timer) {
      increment();
    });
  }

  void pauseAutoCount() {
    currentState.value = AppState.paused;
    _autoTimer?.cancel();
  }

  void resumeAutoCount() {
    if (currentMode.value == CounterMode.automatic) {
      startAutoCount();
    }
  }

  void stopAutoCount() {
    currentState.value = AppState.idle;
    _autoTimer?.cancel();
  }

  void reset() {
    counter.value = 0;
    currentState.value = AppState.idle;
    currentMode.value = CounterMode.manual;
    sessionStartTime.value = DateTime.now();
    totalClicks.value = 0;
    _autoTimer?.cancel();
  }

  void setMode(CounterMode mode) {
    currentMode.value = mode;
    currentState.value = AppState.idle;
    _autoTimer?.cancel();
  }

  void setTarget(int target) {
    targetValue.value = target;
  }

  void setAutoSpeed(int seconds) {
    autoSpeed.value = seconds;
    // Si está corriendo automáticamente, reinicia con nueva velocidad
    if (currentState.value == AppState.counting &&
        currentMode.value == CounterMode.automatic) {
      startAutoCount();
    }
  }

  @override
  void onClose() {
    _autoTimer?.cancel();
    super.onClose();
  }
}
