class Product {
  final String id;
  final String name;
  final String image;
  final String price;
  final String ordered;
  final int category;

  Product(
      this.id, this.name, this.image, this.price, this.ordered, this.category);

  Product.fromJson(Map<String, dynamic> json)
      : id = json['id'] ?? "",
        name = json['name'] ?? "",
        image = json['image'] ?? "",
        price = json['price'] ?? "",
        ordered = json['ordered'] ?? "",
        category = json['category'] ?? 0;
}
