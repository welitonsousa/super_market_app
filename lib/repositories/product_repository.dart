import 'package:get_storage/get_storage.dart';
import 'package:w_vendas/models/product_model.dart';

class ProductRepository {
  final GetStorage storage;
  ProductRepository({required this.storage});

  List<ProductModel> findAll() {
    final res = storage.read('products');
    if (res == null) return [];
    return List<ProductModel>.from(
      (res as List).map(ProductModel.fromMap),
    );
  }

  ProductModel create({
    required String name,
    required double price,
    required String barCode,
  }) {
    final products = findAll();
    final index = products.indexWhere((p) => p.barCode == barCode);

    if (index != -1) {
      throw 'O produto ${products[index].name} já usa este código de barras';
    }

    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final product = ProductModel(
      id: id,
      name: name,
      price: price,
      barCode: barCode,
    );
    products.add(product);
    storage.write('products', products.map((p) => p.toMap()).toList());
    return product;
  }

  void delete({required String id}) {
    final products = findAll();
    final index = products.indexWhere((p) => p.id == id);
    if (index == -1) throw 'Produto não encontrado';
    products.removeAt(index);
    storage.write('products', products.map((p) => p.toMap()).toList());
  }

  ProductModel update({required ProductModel product}) {
    final products = findAll();
    final index = products.indexWhere((p) => p.id == product.id);

    if (index == -1) throw 'Produto não encontrado';
    if (products[index].barCode != product.barCode) {
      final indexProduct =
          products.indexWhere((p) => p.barCode == product.barCode);
      if (indexProduct != -1) {
        throw 'O produto ${products[index].name} já usa este código de barras';
      }
    }

    products[index] = product;
    storage.write('products', products.map((p) => p.toMap()).toList());
    return product;
  }
}
