// ignore_for_file: public_member_api_docs

import 'dart:ui';

class PathHistory {
  PathHistory()
      : paths = <MapEntry<Path, Paint>>[],
        _inDrag = false,
        currentPaint = Paint();

  final List<MapEntry<Path, Paint>> paths;
  Paint currentPaint;
  bool _inDrag;

  void undo() {
    if (!_inDrag && paths.isNotEmpty) {
      paths.removeLast();
    }
  }

  void clear() {
    if (!_inDrag) {
      paths.clear();
    }
  }

  void add(Offset startPoint) {
    if (_inDrag) {
      return;
    }
    _inDrag = true;
    final Path path = Path();
    path.moveTo(startPoint.dx, startPoint.dy);
    paths.add(MapEntry<Path, Paint>(path, currentPaint));
  }

  void updateCurrent(Offset nextPoint) {
    if (!_inDrag) {
      return;
    }
    final Path path = paths.last.key;
    path.lineTo(nextPoint.dx, nextPoint.dy);
  }

  void endCurrent() {
    _inDrag = false;
  }

  void draw(Canvas canvas, Size size) {
    for (final MapEntry<Path, Paint> path in paths) {
      canvas.drawPath(path.key, path.value);
    }
  }
}
