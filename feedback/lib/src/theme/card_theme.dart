// ignore_for_file: public_member_api_docs

class FeedbackCardThemeData {
  FeedbackCardThemeData({this.width = 400, this.height = 250});

  late final double width;
  late final double height;

  FeedbackCardThemeData copyWith({
    double? width,
    double? height,
  }) {
    return FeedbackCardThemeData(
      width: width ?? this.width,
      height: height ?? this.height,
    );
  }
}
