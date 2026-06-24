// ignore_for_file: public_member_api_docs

import 'package:feedback/src/painter/controller.dart';
import 'package:feedback/src/painter/path_history.dart';
import 'package:flutter/widgets.dart' hide Image;

class Painter extends StatefulWidget {
  Painter(this.painterController)
      : super(key: ValueKey<PainterController>(painterController));

  final PainterController painterController;

  @override
  State<Painter> createState() => _PainterState();
}

class _PainterState extends State<Painter> {
  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: GestureDetector(
        onPanStart: _onPanStart,
        onPanUpdate: _onPanUpdate,
        onPanEnd: _onPanEnd,
        child: CustomPaint(
          willChange: true,
          painter: _PainterPainter(
            widget.painterController.pathHistory,
            repaint: widget.painterController,
          ),
        ),
      ),
    );
  }

  void _onPanStart(DragStartDetails start) {
    final Offset pos = (context.findRenderObject() as RenderBox)
        .globalToLocal(start.globalPosition);
    widget.painterController.pathHistory.add(pos);
    widget.painterController.onPan();
  }

  void _onPanUpdate(DragUpdateDetails update) {
    final Offset pos = (context.findRenderObject() as RenderBox)
        .globalToLocal(update.globalPosition);
    widget.painterController.pathHistory.updateCurrent(pos);
    widget.painterController.onPan();
  }

  void _onPanEnd(DragEndDetails end) {
    widget.painterController.pathHistory.endCurrent();
    widget.painterController.onPan();
  }
}

class _PainterPainter extends CustomPainter {
  _PainterPainter(
    this._path, {
    super.repaint,
  });

  final PathHistory _path;

  @override
  void paint(Canvas canvas, Size size) {
    _path.draw(canvas, size);
  }

  @override
  bool shouldRepaint(_PainterPainter oldDelegate) {
    return true;
  }
}
