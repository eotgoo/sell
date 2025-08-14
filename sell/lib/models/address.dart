class Address {
  final String name;
  final String phone;
  final String street;
  final String zipcode;

  Address(this.name, this.phone, this.street, this.zipcode);

  Address.fromJson(Map<String, dynamic> json)
      : name = json['name'] as String,
        phone = json['phone'] as String,
        street = json['street'] as String,
        zipcode = json['zipcode'] as String;
}
