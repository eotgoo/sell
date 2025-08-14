import 'product.dart';

class Order {
  final String name;
  final String address;
  final String price;

  final Product product;

  Order(this.name, this.address, this.price, this.product);

  Order.fromJson(Map<String, dynamic> json)
      : name = json['name'] as String,
        address = json['image'] as String,
        price = json['price'] as String,
        product = json['ordered'] as Product;
}
