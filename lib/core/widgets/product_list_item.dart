import 'package:flutter/material.dart';
import 'package:w_vendas/models/product_model.dart';

class ProductListItem extends StatelessWidget {
  final ProductModel product;
  final Function()? onDelete;
  const ProductListItem({super.key, required this.product, this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            product.barCode,
            style: TextStyle(fontSize: 24),
          ),
        ),
        Expanded(
          child: Text(
            product.name,
            style: TextStyle(fontSize: 24),
          ),
        ),
        Expanded(
          child: Text(
            product.moneyPrice,
            style: TextStyle(fontSize: 24),
          ),
        ),
        if (onDelete != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: IconButton(
              icon: const Icon(
                Icons.delete,
                color: Colors.red,
              ),
              onPressed: onDelete,
              tooltip: 'Excluir produto',
            ),
          ),
      ],
    );
  }
}
