import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:w_vendas/core/extensions/double_ext.dart';
import 'package:w_vendas/core/widgets/app_snackbar.dart';
import 'package:w_vendas/models/product_model.dart';
import 'package:w_vendas/models/saled_product_model.dart';
import 'package:w_vendas/modules/sale/sale_new/widgets/find_product_dialog.dart';
import 'package:w_vendas/modules/sale/sale_new/widgets/finish_sale_dialog.dart';
import 'package:w_vendas/repositories/product_repository.dart';
import 'package:w_vendas/repositories/sale_repository.dart';

class SaleNewController extends GetxController {
  final ProductRepository repository;
  final SaleRepository saleRepository;

  SaleNewController({required this.repository, required this.saleRepository});

  final _products = <ProductModel>[];
  final salesProducts = <SaledProductModel>[].obs;

  final displayProduct = Rxn<ProductModel>();

  final controllerCode = TextEditingController();
  final controllerQuantity = TextEditingController();
  final controllerPrice = TextEditingController();
  final controllerSubTotal = TextEditingController();
  final focusCode = FocusNode();
  final focusQuantity = FocusNode();

  @override
  void onInit() {
    _findAllProducts();
    _clearDisplayProduct();
    super.onInit();
  }

  @override
  void onClose() {
    controllerCode.dispose();
    controllerQuantity.dispose();
    controllerPrice.dispose();
    controllerSubTotal.dispose();
    super.onClose();
  }

  void _findAllProducts() {
    _products.addAll(repository.findAll());
  }

  void _clearDisplayProduct({bool clearCode = true}) {
    displayProduct.value = null;
    if (clearCode) controllerCode.text = '';

    controllerPrice.text = 'R\$ 0,00';
    controllerQuantity.text = '1';
    controllerSubTotal.text = 'R\$ 0,00';
  }

  double get totalSale {
    final total = salesProducts.fold<double>(0.0, (old, e) => old + e.total);
    return total;
  }

  void subTotalCalculate() {
    final price = controllerPrice.text.toPrice();
    final quantity = controllerQuantity.text.toPrice();
    final subTotal = price * quantity;

    controllerSubTotal.text = subTotal.displayPrice();
  }

  void findProductByBarCode(String value) {
    var code = value.trim();
    var quantity = '1';
    if (value.contains('*')) {
      final list = value.split('*');
      quantity = list[0].trim();
      code = list[1].trim();
    }
    final index = _products.indexWhere((p) => p.barCode == code);
    if (index == -1) return _clearDisplayProduct(clearCode: false);
    final product = _products[index];
    displayProduct.value = product;
    controllerPrice.text = product.moneyPrice;
    controllerQuantity.text = quantity;
    subTotalCalculate();
  }

  void addProductToSale() {
    if (displayProduct.value == null) {
      AppSnackbar.error(message: 'Produto não encontrado');
      focusCode.requestFocus();
      _clearDisplayProduct();
      return;
    }
    final saleProduct = SaledProductModel(
      quantity: double.tryParse(controllerQuantity.text) ?? 1.0,
      product: ProductModel(
        id: displayProduct.value!.id,
        name: displayProduct.value!.name,
        price: controllerPrice.text.toPrice(),
        barCode: displayProduct.value!.barCode,
      ),
    );

    salesProducts.add(saleProduct);
    _clearDisplayProduct();
  }

  void cancelSale() {
    salesProducts.clear();
    _clearDisplayProduct();
  }

  void finishSale() {
    if (salesProducts.isNotEmpty) {
      Get.dialog(FinishSaleDialog(
        totalSale: totalSale,
        onConfirm: (payment) {
          saleRepository.create(
            total: totalSale,
            products: salesProducts,
            paymentType: payment,
          );
          AppSnackbar.success(message: 'Venda finalizada com sucesso');
          cancelSale();
        },
      ));
    } else {
      AppSnackbar.error(message: 'Nenhum produto adicionado à venda');
    }
  }

  void deleteItem(int index) {
    salesProducts.removeAt(index);
    AppSnackbar.success(message: 'Item removido com sucesso');
    focusCode.requestFocus();
  }

  void requestQuantityFocus() {
    focusQuantity.requestFocus();
  }

  void searchProduct() {
    Get.dialog(FindProductDialog(
      products: _products,
      onSelect: (product) {
        displayProduct.value = product;
        controllerCode.text = product.barCode;
        controllerPrice.text = product.moneyPrice;
        controllerQuantity.text = '1';
        subTotalCalculate();
      },
    ));
    focusCode.requestFocus();
  }
}
