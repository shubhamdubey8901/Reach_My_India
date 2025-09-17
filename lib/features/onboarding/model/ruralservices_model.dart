class RuralServices {
  final String title;

  RuralServices({
    required this.title,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
    };
  }

  factory RuralServices.fromMap(Map<String, dynamic> map) {
    return RuralServices(
      title: map['title'],
    );
  }
}
