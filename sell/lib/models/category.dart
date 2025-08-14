class Category {
  final String id;
  final String name;
  final String image;

  Category(this.id, this.image, this.name);

  Category.fromJson(Map<String, dynamic> json)
      : id = json['id'] as String,
        name = json['name'] as String,
        image = json['image'] as String;
}
