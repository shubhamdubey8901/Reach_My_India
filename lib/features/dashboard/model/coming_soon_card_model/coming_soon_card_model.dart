class FeatureCardData {
  final String title;
  final String subtitle;
  final String background;
  final String button;

  FeatureCardData({
    required this.title,
    required this.subtitle,
    required this.background,
    required this.button,
  });

  factory FeatureCardData.fromJson(Map<String, dynamic> json) {
    return FeatureCardData(
      title: json['title'],
      subtitle: json['subtitle'],
      background: json['background'],
      button: json['button'],
    );
  }
}
