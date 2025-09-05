class ServiceLinkModel {
  String category;
  String subCategory;
  String link;
  String? id;

  ServiceLinkModel({
    required this.category,
    required this.subCategory,
    required this.link,
    this.id,
  });

  factory ServiceLinkModel.fromMap(Map<String, dynamic> map) {
    return ServiceLinkModel(
      category: map['category'],
      subCategory: map['subCategory'],
      link: map['link'],
      id: map['id'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'category': category,
      'subCategory': subCategory,
      'link': link,
      'id': id,
    };
  }
}
