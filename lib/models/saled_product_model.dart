import 'package:w_vendas/models/product_model.dart';

class SaledProductModel {
  final double quantity;
  final ProductModel product;

  double get total => quantity * product.price;
  SaledProductModel({required this.quantity, required this.product});

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'quantity': quantity,
      'product': product.toMap(),
    };
  }

  factory SaledProductModel.fromMap(Map map) {
    return SaledProductModel(
      quantity: map['quantity'] as double,
      product: ProductModel.fromMap(map['product']),
    );
  }
}
