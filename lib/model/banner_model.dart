class BannerModel {
  String? id;
  final String imageUrl;
  final String title;
  final String description;
  final String category;

  BannerModel({
    this.id,
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.category,
  });

  Map<String, dynamic> toMap() => {
    "id": id,
    "imageUrl": imageUrl,
    "title": title,
    "description": description,
    "category": category,
  };

  factory BannerModel.fromMap(Map<String, dynamic> map) {
    return BannerModel(
      id: map["id"] ?? "",
      imageUrl: map["imageUrl"] ?? "",
      title: map["title"] ?? "",
      description: map["description"] ?? "",
      category: map["category"] ?? "",
    );
  }
}
