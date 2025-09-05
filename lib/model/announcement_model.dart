class AnnouncementModel {
  String? id;
  String category;
  String text;

  AnnouncementModel({this.id, required this.text,required this.category});

  factory AnnouncementModel.fromMap(Map<String, dynamic> map) {
    return AnnouncementModel(id: map["id"], text: map["text"], category: map["category"]);
  }

  Map<String, dynamic> toMap() {
    return {"id": id, "text": text, "category": category};
  }
}
