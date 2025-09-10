enum AppState { idle, counting, paused, completed }

enum CounterMode { manual, automatic, target }

class CounterData {
  final int value;
  final DateTime lastUpdate;
  final AppState state;
  final CounterMode mode;

  CounterData({
    required this.value,
    required this.lastUpdate,
    required this.state,
    required this.mode,
  });

  CounterData copyWith({
    int? value,
    DateTime? lastUpdate,
    AppState? state,
    CounterMode? mode,
  }) {
    return CounterData(
      value: value ?? this.value,
      lastUpdate: lastUpdate ?? this.lastUpdate,
      state: state ?? this.state,
      mode: mode ?? this.mode,
    );
  }
}
