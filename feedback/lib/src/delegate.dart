// ignore_for_file: public_member_api_docs

import 'package:flutter/material.dart';

const screenshotId = 'screenshot_id';
const controlsColumnId = 'controls_column_id';
const sheetId = 'sheet_id';
const cardId = 'card_id';

class FeedbackLayoutDelegate extends MultiChildLayoutDelegate {
  FeedbackLayoutDelegate({
    required this.query,
    required this.sheetFraction,
    required this.previewPadding,
    required this.displayFeedback,
    required this.animationProgress,
  });

  final bool displayFeedback;
  final double sheetFraction;
  final MediaQueryData query;
  final double animationProgress;

  // Padding added around the preview so it visually "shrinks" rather than
  // flush-filling the available area in height-limited layouts.
  final double previewPadding;

  double get screenHeight => query.size.height;

  double get safeAreaHeight => query.padding.top;

  double get keyboardHeight => query.viewInsets.bottom;

  // Fraction of screen height taken up by the screenshot preview.
  double get screenshotFraction =>
      1 - sheetFraction - (safeAreaHeight / screenHeight);

  double get screenshotHeight => screenshotFraction * screenHeight;

  // Padding added around the preview so it visually "shrinks" rather than
  // flush-filling the available area in height-limited layouts.
  // Small pad for card mode to keep screenshotY > 0 (visible centering).
  // static const double _cardPreviewPad = 4.0;

  @override
  void performLayout(Size size) {
    if (!displayFeedback) {
      layoutChild(screenshotId, BoxConstraints.tight(size));
      return;
    }

    // ── Step 1: layout card first (actual fixed size matters) ─────────────────

    Size cardSize = Size.zero;
    if (hasChild(cardId)) {
      cardSize = layoutChild(cardId, BoxConstraints.loose(size));
    }

    // For the card: use measured height (fixed widget).
    // For the sheet: use sheetFraction * size.height — a DraggableScrollableSheet
    // reports its max possible height when given loose constraints, not its
    // collapsed height. Using the fraction avoids consuming all available space.
    final double expectedFloatingHeight =
        cardSize.height > 0 ? cardSize.height : sheetFraction * size.height;

    // ── Step 2: layout controls, constrained to space above the float ─────────

    final double controlsAvailableHeight = (size.height -
            animationProgress * expectedFloatingHeight -
            safeAreaHeight)
        .clamp(0.0, double.infinity);

    final Size controlsSize = layoutChild(
      controlsColumnId,
      BoxConstraints.loose(Size(size.width, controlsAvailableHeight)),
    );

    // ── Step 3: layout screenshot with BoxFit.contain so it shrinks ───────────
    // Card width is excluded (card sits beside the preview horizontally).
    // Vertical preview padding ensures visible breathing room in height-limited
    // layouts so the centering formula always produces a non-zero y offset.

    final Size screenShotSize = layoutChild(
      screenshotId,
      BoxConstraints.tight(
        applyBoxFit(
          BoxFit.contain,
          query.size,
          Size(
            // Card only occupies the bottom-right corner, so don't subtract
            // its width here — that keeps height as the limiting dimension
            // and produces a much taller preview.
            size.width - animationProgress * controlsSize.width,
            size.height -
                animationProgress * expectedFloatingHeight -
                animationProgress * (2 * previewPadding),
          ),
        ).destination,
      ),
    );

    // ── Step 4: position everything ───────────────────────────────────────────

    final double remainingWidth =
        query.size.width - screenShotSize.width - controlsSize.width;

    // Center the preview in the space above the floating element.
    final double spaceAboveFloat =
        size.height - animationProgress * expectedFloatingHeight;
    final double screenshotY = (spaceAboveFloat - screenShotSize.height) / 2;

    positionChild(
      screenshotId,
      Offset(animationProgress * remainingWidth / 2, screenshotY),
    );

    // Center controls vertically in the space above the floating element.
    positionChild(
      controlsColumnId,
      Offset(
        size.width -
            animationProgress * (controlsSize.width + remainingWidth / 2),
        safeAreaHeight + (controlsAvailableHeight - controlsSize.height) / 2,
      ),
    );

    // ── Step 5: layout + position sheet LAST ──────────────────────────────────
    // The sheet is given full loose constraints (DraggableScrollableSheet needs
    // space to expand on drag). It is positioned so its collapsed portion sits
    // at the bottom, consistent with sheetFraction.

    if (hasChild(sheetId)) {
      final double sheetHeight = layoutChild(
        sheetId,
        BoxConstraints.loose(
          Size(size.width, size.height - query.viewInsets.bottom),
        ),
      ).height;
      positionChild(
        sheetId,
        Offset(
          0,
          size.height -
              animationProgress * (sheetHeight + query.viewInsets.bottom),
        ),
      );
    }

    // Card slides in from the right edge, anchored to the bottom-right corner.
    if (hasChild(cardId)) {
      positionChild(
        cardId,
        Offset(
          size.width - animationProgress * cardSize.width,
          size.height - cardSize.height,
        ),
      );
    }
  }

  @override
  bool shouldRelayout(covariant FeedbackLayoutDelegate oldDelegate) {
    return query != oldDelegate.query ||
        sheetFraction != oldDelegate.sheetFraction ||
        animationProgress != oldDelegate.animationProgress;
  }
}
