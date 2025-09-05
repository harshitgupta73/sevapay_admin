class CibilLinkModel {
  String? id;
  String? link;

  CibilLinkModel({this.id, this.link});

  factory CibilLinkModel.fromMap(Map<String, dynamic> map) {
    return CibilLinkModel(id: map['id'], link: map['link']);
  }

  Map<String, dynamic> toMap() {
    return {'id': id, 'link': link};
  }
}
