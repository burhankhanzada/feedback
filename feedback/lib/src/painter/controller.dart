// ignore_for_file: public_member_api_docs

import 'package:feedback/src/painter/path_history.dart';
import 'package:flutter/material.dart';

class PainterController extends ChangeNotifier {
  PainterController() : pathHistory = PathHistory();

  Color _drawColor = const Color.fromARGB(255, 0, 0, 0);

  double _thickness = 1;
  final PathHistory pathHistory;

  Color get drawColor => _drawColor;
  set drawColor(Color color) {
    _drawColor = color;
    _updatePaint();
  }

  double get thickness => _thickness;
  set thickness(double thickness) {
    _thickness = thickness;
    _updatePaint();
  }

  void _updatePaint() {
    final Paint paint = Paint()
      ..color = drawColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = thickness
      ..strokeCap = StrokeCap.round;
    pathHistory.currentPaint = paint;
    notifyListeners();
  }

  void undo() {
    pathHistory.undo();
    notifyListeners();
  }

  void clear() {
    pathHistory.clear();
    notifyListeners();
  }

  void onPan() {
    notifyListeners();
  }

  int getStepCount() {
    return pathHistory.paths.length;
  }

  @visibleForTesting
  void addMockStep() {
    pathHistory.paths.add(MapEntry<Path, Paint>(Path(), Paint()));
  }
}
