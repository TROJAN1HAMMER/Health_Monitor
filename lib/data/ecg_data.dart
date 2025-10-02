import 'dart:async';
import 'dart:math';
import 'package:fl_chart/fl_chart.dart';

class ECGDataSimulator {
  static final Map<String, List<FlSpot>> _data = {
    'I': [], 'II': [], 'III': [], 'aVR': [], 'aVL': [], 'aVF': []
  };

  static final StreamController<Map<String, List<FlSpot>>> _controller =
  StreamController.broadcast();

  static late Timer _timer;
  static double _x = 0;

  static final random = Random();

  static Stream<Map<String, List<FlSpot>>> get stream => _controller.stream;

  static Map<String, List<FlSpot>> get initialData => _data;

  static void start() {
    _timer = Timer.periodic(const Duration(milliseconds: 100), (_) {
      _x += 0.1;
      _data.forEach((key, list) {
        if (list.length > 100) list.removeAt(0);
        list.add(FlSpot(_x, sin(_x * 2 + key.hashCode % 10) + random.nextDouble() * 0.1));
      });
      _controller.add({..._data});
    });
  }

  static void stop() {
    _timer.cancel();
  }
}
