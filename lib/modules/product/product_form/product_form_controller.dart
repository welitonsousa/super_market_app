// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:w_vendas/core/widgets/app_snackbar.dart';
import 'package:w_vendas/models/product_model.dart';
import 'package:w_vendas/repositories/product_repository.dart';

class ProductFormController extends GetxController {
  final ProductRepository repository;
  ProductFormController({required this.repository});

  final controllerName = TextEditingController();
  final controllerCode = TextEditingController();
  final controllerPrice = TextEditingController();
  final formKey = GlobalKey<FormState>();
  ProductModel? product;

  @override
  void onClose() {
    controllerName.dispose();
    controllerCode.dispose();
    controllerPrice.dispose();
    super.onClose();
  }

  @override
  void onInit() {
    loadItens();
    super.onInit();
  }

  void loadItens() {
    final args = Get.arguments;
    if (args is ProductModel) {
      product = args;
      controllerName.text = product!.name;
      controllerCode.text = product!.barCode;
      controllerPrice.text =
          'R\$ ${product!.price.toStringAsFixed(2).replaceAll('.', ',')}';
    }
  }

  void save() {
    if (formKey.currentState?.validate() ?? false) {
      try {
        final name = controllerName.text;
        final code = controllerCode.text;
        final price = double.tryParse(
            controllerPrice.text.replaceAll('R\$', '').replaceAll(',', '.'));
        if (price == null) throw 'Preço inválido';
        if (product != null) {
          repository.update(
            product: ProductModel(
              id: product!.id,
              name: name,
              price: price,
              barCode: code,
            ),
          );
          Get.back(result: product);
        } else {
          final res = repository.create(
            name: name,
            barCode: code,
            price: price,
          );
          Get.back(result: res);
        }
        AppSnackbar.success(message: 'Produto salvo com sucesso');
      } catch (e) {
        AppSnackbar.error(message: e.toString());
      }
    }
  }
}
