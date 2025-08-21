import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:w_vendas/core/widgets/app_form_field.dart';
import 'package:w_vendas/core/widgets/product_list_item.dart';
import 'package:w_vendas/models/product_model.dart';
import 'package:w_vendas/modules/sale/sale_new/widgets/saled_list_item.dart';
import 'package:w_vendas/routes/get_pages.dart';

import 'product_list_controller.dart';

class ProductListPage extends GetView<ProductListController> {
  const ProductListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: AppBar(title: const Text('Produtos')),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            final res = await Get.toNamed(AppPages.PRODUCT_FORM);
            if (res is ProductModel) {
              controller.addProduct(res);
            }
          },
          child: const Icon(Icons.add),
        ),
        body: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding: const EdgeInsets.all(12),
                constraints: BoxConstraints(maxWidth: 400),
                child: AppFormField(
                  label: 'Pesquisar produto',
                  controller: controller.controllerSearch,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  SaledListItem(
                    label: 'Código de Barras',
                    fontSize: 24,
                  ),
                  SaledListItem(
                    label: 'Nome',
                    fontSize: 24,
                  ),
                  SaledListItem(
                    label: 'Preço',
                    fontSize: 24,
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      'Ação',
                      style: TextStyle(fontSize: 24),
                    ),
                  ),
                ],
              ),
            ),
            Divider(),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: controller.products.length,
                itemBuilder: (context, index) {
                  final product = controller.products[index];
                  return GestureDetector(
                    onTap: () async {
                      final res = await Get.toNamed(
                        AppPages.PRODUCT_FORM,
                        arguments: product,
                      );
                      if (res is ProductModel) {
                        controller.editProduct(res);
                      }
                    },
                    child: MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: ProductListItem(
                        product: product,
                        onDelete: () => controller.deleteProduct(product),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
