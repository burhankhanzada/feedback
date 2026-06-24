// ignore_for_file: public_member_api_docs

class FeedbackCardThemeData {
  FeedbackCardThemeData({this.width = 400, this.height = 160, this.margin = 8});

  late final double width;
  late final double height;
  late final double margin;

  FeedbackCardThemeData copyWith({
    double? width,
    double? height,
    double? margin,
  }) {
    return FeedbackCardThemeData(
      width: width ?? this.width,
      height: height ?? this.height,
      margin: margin ?? this.margin,
    );
  }
}
