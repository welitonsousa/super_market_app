import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:w_vendas/core/widgets/app_form_field.dart';
import 'package:w_vendas/core/widgets/product_list_item.dart';
import 'package:w_vendas/models/product_model.dart';
import 'package:w_vendas/modules/sale/sale_new/widgets/saled_list_item.dart';

class FindProductDialog extends StatefulWidget {
  final List<ProductModel> products;
  final void Function(ProductModel product)? onSelect;

  const FindProductDialog({
    super.key,
    required this.products,
    this.onSelect,
  });

  @override
  State<FindProductDialog> createState() => _FindProductDialogState();
}

class _FindProductDialogState extends State<FindProductDialog> {
  final controllerSearch = TextEditingController();

  List<ProductModel> get products {
    final q = controllerSearch.text.toUpperCase();
    return widget.products.where((p) {
      return p.name.contains(q);
    }).toList();
  }

  @override
  void dispose() {
    controllerSearch.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        padding: const EdgeInsets.all(20),
        constraints: const BoxConstraints(maxWidth: 600),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppFormField(
              label: 'Pesquisar',
              autofocus: true,
              controller: controllerSearch,
              onFieldSubmitted: (_) {
                if (products.isNotEmpty) {
                  widget.onSelect?.call(products.first);
                  Get.back();
                }
              },
              onChanged: (_) {
                setState(() {});
              },
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                SaledListItem(
                  label: 'Código',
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
              ],
            ),
            Divider(),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return GestureDetector(
                    onTap: () async {
                      if (widget.onSelect != null) {
                        widget.onSelect!(product);
                      }
                      Get.back();
                    },
                    child: MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: ProductListItem(product: product),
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
