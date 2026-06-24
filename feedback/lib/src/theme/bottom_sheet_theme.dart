// ignore_for_file: public_member_api_docs

import 'package:feedback/src/theme/colors_and_styles.dart';
import 'package:flutter/material.dart';

class FeedbackBottomSheetThemeData {
  FeedbackBottomSheetThemeData(
      {this.feedbackSheetColor = lightGrey,
      this.feedbackSheetHeight = .25,
      this.bottomSheetDescriptionStyle = defaultBottomSheetDescriptionStyle,
      this.bottomSheetTextInputStyle = defaultBottomSheetTextInputStyle,
      this.sheetIsDraggable = true,
      Brightness? brightness,
      Color? dragHandleColor}) {
    final bool isDark = brightness == Brightness.dark;
    this.dragHandleColor =
        dragHandleColor ?? (isDark ? Colors.black26 : Colors.white38);
  }

  /// Color of the drag handle on the feedback sheet
  late final Color dragHandleColor;

  /// The background color of the bottom sheet in which the user can input
  /// his feedback and thoughts.
  final Color feedbackSheetColor;

  /// The height of the bottom sheet as a fraction of the screen height.
  ///
  /// Values between .2 and .3 are usually ideal.
  final double feedbackSheetHeight;

  /// Text Style of the text above of the feedback text input.
  final TextStyle bottomSheetDescriptionStyle;

  /// Text Style of the text input.
  final TextStyle bottomSheetTextInputStyle;

  /// Whether or not the bottom sheet is draggable.
  ///
  /// If this is set to true, the user feedback form will be wrapped in a
  /// [DraggableScrollableSheet] that will expand when the user drags upward on
  /// it. This is useful for large feedback forms.
  final bool sheetIsDraggable;

  /// Creates a copy of the current [FeedbackBottomSheetThemeData] with the given
  /// optional fields replaced with the given values.
  FeedbackBottomSheetThemeData copyWith({
    bool? sheetIsDraggable,
    Color? dragHandleColor,
    Color? feedbackSheetColor,
    double? feedbackSheetHeight,
    TextStyle? bottomSheetDescriptionStyle,
    TextStyle? bottomSheetTextInputStyle,
  }) {
    return FeedbackBottomSheetThemeData(
      sheetIsDraggable: sheetIsDraggable ?? this.sheetIsDraggable,
      dragHandleColor: dragHandleColor ?? this.dragHandleColor,
      feedbackSheetColor: feedbackSheetColor ?? this.feedbackSheetColor,
      feedbackSheetHeight: feedbackSheetHeight ?? this.feedbackSheetHeight,
      bottomSheetDescriptionStyle:
          bottomSheetDescriptionStyle ?? this.bottomSheetDescriptionStyle,
      bottomSheetTextInputStyle:
          bottomSheetTextInputStyle ?? this.bottomSheetTextInputStyle,
    );
  }
}
