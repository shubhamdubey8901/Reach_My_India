class Service {
  final String title;
  final String image;
  String? subtitle;

  Service({
    required this.title,
    required this.image,
    this.subtitle,
  });

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'image': image,
      'subtitle': subtitle ?? '',
    };
  }

  factory Service.fromMap(Map<String, dynamic> map) {
    return Service(
      title: map['title'],
      image: map['image'],
      subtitle: map['subtitle'],
    );
  }
}
