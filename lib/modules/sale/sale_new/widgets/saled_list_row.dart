import 'package:flutter/material.dart';
import 'package:w_vendas/core/extensions/double_ext.dart';
import 'package:w_vendas/models/saled_product_model.dart';
import 'package:w_vendas/modules/sale/sale_new/widgets/saled_list_item.dart';

class SaledListRow extends StatelessWidget {
  final int index;
  final SaledProductModel saleProduct;
  final void Function()? onDelete;
  const SaledListRow({
    super.key,
    required this.saleProduct,
    this.index = 0,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SaledListItem(label: index.toString().padLeft(3, '0')),
        SaledListItem(label: saleProduct.product.name, flex: 4),
        SaledListItem(
          label: saleProduct.quantity.displayIntOrDouble(),
          textAlign: TextAlign.end,
          flex: 1,
        ),
        SaledListItem(
          label: saleProduct.product.price.displaySimplePrice(),
          textAlign: TextAlign.end,
        ),
        SizedBox(width: 10),
        SaledListItem(
          label: saleProduct.total.displaySimplePrice(),
          textAlign: TextAlign.end,
        ),
        Expanded(
          child: IconButton(
            icon: Icon(Icons.delete),
            onPressed: onDelete,
          ),
        )
      ],
    );
  }
}
