class ProductModel {
  final String id;
  final String name;
  final double price;
  final String barCode;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.barCode,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'price': price,
      'barCode': barCode,
    };
  }

  String get moneyPrice {
    return 'R\$ ${price.toStringAsFixed(2).replaceAll('.', ',')}';
  }

  factory ProductModel.fromMap(map) {
    return ProductModel(
      id: map['id'] as String,
      barCode: map['barCode'] as String,
      name: map['name'] as String,
      price: map['price'] as double,
    );
  }
}
