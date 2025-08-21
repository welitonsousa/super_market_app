import 'package:get_storage/get_storage.dart';
import 'package:w_vendas/models/enums/payment_type_enum.dart';
import 'package:w_vendas/models/sale_model.dart';
import 'package:w_vendas/models/saled_product_model.dart';

class SaleRepository {
  final GetStorage storage;
  const SaleRepository({required this.storage});

  List<SaleModel> findAll() {
    final res = storage.read('sales');
    if (res == null) return [];
    return List<SaleModel>.from(
      (res as List).map(SaleModel.fromMap),
    );
  }

  SaleModel create({
    required double total,
    PaymentTypeEnum paymentType = PaymentTypeEnum.cash,
    required List<SaledProductModel> products,
  }) {
    final sales = findAll();
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final sale = SaleModel(
      id: id,
      date: DateTime.now(),
      total: total,
      paymentType: paymentType,
      products: products,
    );
    sales.add(sale);
    storage.write('sales', sales.map((s) => s.toMap()).toList());
    return sale;
  }

  void delete({required String id}) {
    final sales = findAll();
    final index = sales.indexWhere((s) => s.id == id);
    if (index == -1) throw 'Venda não encontrada';
    sales.removeAt(index);
    storage.write('sales', sales.map((s) => s.toMap()).toList());
  }
}
