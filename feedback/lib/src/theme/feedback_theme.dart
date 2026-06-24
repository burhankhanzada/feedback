import 'package:feedback/src/theme/bottom_sheet_theme.dart';
import 'package:feedback/src/theme/card_theme.dart';
import 'package:feedback/src/theme/colors_and_styles.dart';
import 'package:flutter/material.dart';

/// See the following image to get a better understanding of the properties.
/// ![Theme](https://raw.githubusercontent.com/ueman/feedback/master/img/theme_description.png "Theme")
class FeedbackThemeData {
  /// Creates a [FeedbackThemeData].
  /// ![Theme](https://raw.githubusercontent.com/ueman/feedback/master/img/theme_description.png "Theme")
  FeedbackThemeData(
      {this.previewPadding = 8,
      this.background = Colors.grey,
      this.activeFeedbackModeColor = blue,
      this.drawColors = defaultDrawColors,
      Brightness? brightness,
      ColorScheme? colorScheme,
      FeedbackCardThemeData? cardTheme,
      FeedbackBottomSheetThemeData? bottomSheetTheme})
      :
        // if the user chooses to supply custom drawing colors,
        // make sure there is at least on color to draw with
        assert(
          // ignore: prefer_is_empty
          drawColors.length > 0,
          'There must be at least one color to draw with',
        ) {
    this.cardTheme = cardTheme ?? FeedbackCardThemeData();
    this.bottomSheetTheme = bottomSheetTheme ?? FeedbackBottomSheetThemeData();

    this.brightness = brightness ??= ThemeData.estimateBrightnessForColor(
        this.bottomSheetTheme.feedbackSheetColor);

    final bool isDark = brightness == Brightness.dark;
    this.colorScheme = colorScheme ??
        (isDark
            ? ColorScheme.dark(background: background)
            : ColorScheme.light(background: background));
  }

  /// Create a dark version of the [FeedbackThemeData]
  factory FeedbackThemeData.dark({bool sheetIsDraggable = true}) =>
      FeedbackThemeData(
        brightness: Brightness.dark,
        background: Colors.grey.shade700,
        bottomSheetTheme: FeedbackBottomSheetThemeData().copyWith(
          feedbackSheetColor: darkGrey,
          dragHandleColor: Colors.white38,
          sheetIsDraggable: sheetIsDraggable,
          bottomSheetDescriptionStyle: const TextStyle(color: Colors.white),
        ),
      );

  /// Create a light version of the [FeedbackThemeData]
  factory FeedbackThemeData.light({bool sheetIsDraggable = true}) =>
      FeedbackThemeData(
        background: Colors.grey,
        brightness: Brightness.light,
        bottomSheetTheme: FeedbackBottomSheetThemeData().copyWith(
          feedbackSheetColor: lightGrey,
          dragHandleColor: Colors.black26,
          sheetIsDraggable: sheetIsDraggable,
          bottomSheetDescriptionStyle: defaultBottomSheetDescriptionStyle,
        ),
      );

  /// Brightness of the theme based on the [background] color
  late final Brightness brightness;

  /// The background of the feedback view.
  final Color background;

  /// The color to highlight the currently selected feedback mode.
  final Color activeFeedbackModeColor;

  /// Colors which can be used to draw while in feedback mode.
  final List<Color> drawColors;

  /// [ColorScheme] on the feedback UI
  late final ColorScheme colorScheme;

  /// Padding around the preview.
  late final double previewPadding;

  /// The theme for the card.
  late final FeedbackCardThemeData cardTheme;

  /// The theme for the bottom sheet.
  late final FeedbackBottomSheetThemeData bottomSheetTheme;

  /// Creates a copy of the current [FeedbackThemeData] with the given
  /// optional fields replaced with the given values.
  FeedbackThemeData copyWith({
    Color? background,
    Brightness? brightness,
    List<Color>? drawColors,
    ColorScheme? colorScheme,
    Color? activeFeedbackModeColor,
    FeedbackCardThemeData? cardThemeData,
    FeedbackBottomSheetThemeData? bottomSheetTheme,
  }) {
    return FeedbackThemeData(
      background: background ?? this.background,
      drawColors: drawColors ?? this.drawColors,
      brightness: brightness ?? this.brightness,
      colorScheme: colorScheme ?? this.colorScheme,
      cardTheme: cardThemeData ?? this.cardTheme,
      bottomSheetTheme: bottomSheetTheme ?? this.bottomSheetTheme,
      activeFeedbackModeColor:
          activeFeedbackModeColor ?? this.activeFeedbackModeColor,
    );
  }
}

/// Provides an instance of [FeedbackThemeData] for all descendants.
class FeedbackTheme extends InheritedTheme {
  /// Creates a feedback theme that controls the color, opacity, and size of
  /// descendant widgets.
  ///
  /// Both [data] and [child] arguments must not be null.
  const FeedbackTheme({
    super.key,
    required this.data,
    required super.child,
  });

  /// This [FeedbackThemeData] can be obtained by calling
  /// `FeedbackTheme.of(context)`.
  final FeedbackThemeData data;

  /// The data from the closest instance of this class that encloses the given
  /// context.
  ///
  /// Typical usage is as follows:
  ///
  /// ```dart
  /// FeedbackThemeData theme = FeedbackTheme.of(context);
  /// ```
  static FeedbackThemeData of(BuildContext context) {
    final feedbackThemeData =
        context.dependOnInheritedWidgetOfExactType<FeedbackTheme>();
    return feedbackThemeData?.data ?? FeedbackThemeData();
  }

  @override
  bool updateShouldNotify(FeedbackTheme oldWidget) => data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) {
    final theme = context.findAncestorWidgetOfExactType<FeedbackTheme>();
    return identical(this, theme)
        ? child
        : FeedbackTheme(data: data, child: child);
  }
}
