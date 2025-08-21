import 'package:w_vendas/models/enums/payment_type_enum.dart';
import 'package:w_vendas/models/saled_product_model.dart';

class SaleModel {
  final String id;
  final DateTime date;
  final double total;
  final PaymentTypeEnum paymentType;
  final List<SaledProductModel> products;

  SaleModel({
    required this.id,
    required this.date,
    required this.total,
    required this.paymentType,
    required this.products,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'date': date.millisecondsSinceEpoch,
      'total': total,
      'paymentType': paymentType.name,
      'products': products.map((x) => x.toMap()).toList(),
    };
  }

  factory SaleModel.fromMap(map) {
    return SaleModel(
      id: map['id'] as String,
      date: DateTime.fromMillisecondsSinceEpoch(map['date'] as int),
      total: map['total'] as double,
      paymentType: PaymentTypeEnum.fromString(map['paymentType']),
      products: List<SaledProductModel>.from(
        (map['products']).map<SaledProductModel>(
          (x) => SaledProductModel.fromMap(x as Map<String, dynamic>),
        ),
      ),
    );
  }
}
