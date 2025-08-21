import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:w_vendas/core/widgets/app_big_button.dart';
import 'package:w_vendas/routes/get_pages.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('DW Vendas')),
      body: Center(
        child: Row(
          children: [
            AppBigButton(
              label: 'Relatorio de Vendas',
              icon: Icons.bar_chart,
              onPressed: () {
                Get.toNamed(AppPages.SALE_REPORT);
              },
            ),
            AppBigButton(
              label: 'Produtos',
              icon: Icons.list,
              onPressed: () {
                Get.toNamed(AppPages.PRODUCT_LIST);
              },
            ),
            AppBigButton(
              label: 'Vender',
              icon: Icons.shopping_cart,
              onPressed: () {
                Get.toNamed(AppPages.SALE_NEW);
              },
            ),
          ],
        ),
      ),
    );
  }
}
