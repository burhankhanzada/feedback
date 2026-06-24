import 'package:feedback/feedback.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('copyWith overwrites all properties without changing original', () {
    final theme = FeedbackThemeData(
        background: Colors.grey,
        activeFeedbackModeColor: Colors.blue,
        drawColors: [Colors.orange, Colors.green],
        brightness: Brightness.light,
        colorScheme: const ColorScheme.light(),
        bottomSheetTheme: FeedbackBottomSheetThemeData(
          feedbackSheetHeight: .25,
          sheetIsDraggable: true,
          dragHandleColor: Colors.white,
          feedbackSheetColor: Colors.white,
          bottomSheetDescriptionStyle: const TextStyle(color: Colors.black),
          bottomSheetTextInputStyle: const TextStyle(color: Colors.white),
        ));

    final copy = theme.copyWith(
      background: Colors.red,
      activeFeedbackModeColor: Colors.green,
      drawColors: [Colors.red, Colors.blue],
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(),
      bottomSheetTheme: FeedbackBottomSheetThemeData(
        feedbackSheetHeight: .5,
        sheetIsDraggable: false,
        dragHandleColor: Colors.black,
        feedbackSheetColor: Colors.blue,
        bottomSheetTextInputStyle: const TextStyle(color: Colors.white),
        bottomSheetDescriptionStyle: const TextStyle(color: Colors.black),
      ),
    );

    // ensure overrides apply
    expect(copy.background, Colors.red);
    expect(copy.bottomSheetTheme.feedbackSheetColor, Colors.blue);
    expect(copy.bottomSheetTheme.feedbackSheetHeight, .5);
    expect(copy.activeFeedbackModeColor, Colors.green);
    expect(copy.drawColors, [Colors.red, Colors.blue]);
    expect(copy.bottomSheetTheme.bottomSheetDescriptionStyle,
        const TextStyle(color: Colors.green));
    expect(copy.bottomSheetTheme.bottomSheetTextInputStyle,
        const TextStyle(color: Colors.yellow));
    expect(copy.bottomSheetTheme.sheetIsDraggable, false);
    expect(copy.brightness, Brightness.dark);
    expect(copy.bottomSheetTheme.dragHandleColor, Colors.black);
    expect(copy.colorScheme, const ColorScheme.dark());

    // ensure original theme is not modified
    expect(theme.background, Colors.grey);
    expect(theme.bottomSheetTheme.feedbackSheetColor, Colors.white);
    expect(theme.bottomSheetTheme.feedbackSheetHeight, .25);
    expect(theme.activeFeedbackModeColor, Colors.blue);
    expect(theme.drawColors, [Colors.orange, Colors.green]);
    expect(theme.bottomSheetTheme.bottomSheetDescriptionStyle,
        const TextStyle(color: Colors.black));
    expect(theme.bottomSheetTheme.bottomSheetTextInputStyle,
        const TextStyle(color: Colors.white));
    expect(theme.bottomSheetTheme.sheetIsDraggable, true);
    expect(theme.brightness, Brightness.light);
    expect(theme.bottomSheetTheme.dragHandleColor, Colors.white);
    expect(theme.colorScheme, const ColorScheme.light());
  });
}
