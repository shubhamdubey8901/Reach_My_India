class UrbanServices {
  final String title;

  UrbanServices({
    required this.title,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
    };
  }

  factory UrbanServices.fromMap(Map<String, dynamic> map) {
    return UrbanServices(
      title: map['title'],
    );
  }
}
