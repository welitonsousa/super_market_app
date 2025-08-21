import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:mask/mask.dart';
import 'package:w_vendas/core/extensions/double_ext.dart';
import 'package:w_vendas/core/widgets/app_big_form_field.dart';
import 'package:w_vendas/core/widgets/app_button.dart';
import 'package:w_vendas/modules/sale/sale_new/widgets/saled_list_item.dart';
import 'package:w_vendas/modules/sale/sale_new/widgets/saled_list_row.dart';

import './sale_new_controller.dart';

class SaleNewPage extends GetView<SaleNewController> {
  const SaleNewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => CallbackShortcuts(
        bindings: {
          LogicalKeySet(LogicalKeyboardKey.enter): controller.addProductToSale,
          LogicalKeySet(LogicalKeyboardKey.escape): controller.cancelSale,
          LogicalKeySet(LogicalKeyboardKey.f12): controller.finishSale,
          LogicalKeySet(LogicalKeyboardKey.f8): controller.requestQuantityFocus,
          LogicalKeySet(LogicalKeyboardKey.f3): controller.searchProduct,
          LogicalKeySet(LogicalKeyboardKey.keyQ):
              controller.requestQuantityFocus,
          SingleActivator(LogicalKeyboardKey.keyS, control: true):
              controller.finishSale,
          SingleActivator(LogicalKeyboardKey.keyF, control: true):
              controller.searchProduct,
        },
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Venda'),
            actions: [
              IconButton(
                icon: const Icon(Icons.search),
                onPressed: controller.searchProduct,
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppBigFormField(
                  label: 'Código de Barras',
                  autofocus: true,
                  textInputType: TextInputType.number,
                  textAlign: TextAlign.left,
                  focus: controller.focusCode,
                  controller: controller.controllerCode,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^[0-9\*]+$')),
                  ],
                  onChanged: controller.findProductByBarCode,
                  textInputAction: TextInputAction.done,
                  suffix: Visibility(
                      child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Text(
                      controller.displayProduct.value?.name ?? '',
                      style: const TextStyle(fontSize: 30),
                    ),
                  )),
                ),
                Text('Você tambem pode usar o atalho Qtd*Código '),
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 20,
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.only(top: 30),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(height: 20),
                                  Row(
                                    children: [
                                      SaledListItem(
                                        label: 'Item',
                                      ),
                                      SaledListItem(
                                        label: 'Descrição',
                                        flex: 4,
                                      ),
                                      SaledListItem(
                                        label: 'Qtd',
                                        flex: 1,
                                        textAlign: TextAlign.end,
                                      ),
                                      SaledListItem(
                                        label: 'Preço',
                                        textAlign: TextAlign.end,
                                      ),
                                      SizedBox(width: 10),
                                      SaledListItem(
                                        label: 'Subtotal',
                                        textAlign: TextAlign.end,
                                      ),
                                      Expanded(child: SizedBox())
                                    ],
                                  ),
                                  const Divider(),
                                  Expanded(
                                    child: ListView.builder(
                                      itemCount:
                                          controller.salesProducts.length,
                                      itemBuilder: (context, index) {
                                        final product =
                                            controller.salesProducts[index];
                                        return SaledListRow(
                                          saleProduct: product,
                                          index: index + 1,
                                          onDelete: () =>
                                              controller.deleteItem(index),
                                        );
                                      },
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Column(
                          spacing: 20,
                          children: [
                            SizedBox(height: 20),
                            AppBigFormField(
                              label: 'Quantidade',
                              focus: controller.focusQuantity,
                              controller: controller.controllerQuantity,
                              textInputType: TextInputType.number,
                              onChanged: (_) => controller.subTotalCalculate(),
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                    RegExp(r'^\d*[,]?\d*')),
                              ],
                            ),
                            AppBigFormField(
                              label: 'Preço',
                              onChanged: (_) => controller.subTotalCalculate(),
                              textInputType: TextInputType.number,
                              controller: controller.controllerPrice,
                              inputFormatters: [Mask.money()],
                            ),
                            AppBigFormField(
                              label: 'Subtotal',
                              readOnly: true,
                              textInputType: TextInputType.number,
                              controller: controller.controllerSubTotal,
                              inputFormatters: [Mask.money()],
                            ),
                            Expanded(
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Card(
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 20,
                                        ),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Align(
                                              alignment: Alignment.centerLeft,
                                              child: Text(
                                                'Total',
                                                textAlign: TextAlign.left,
                                                style: TextStyle(
                                                  fontSize: 60,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                            Align(
                                              alignment: Alignment.centerRight,
                                              child: Text(
                                                controller.totalSale
                                                    .displayPrice(),
                                                style: TextStyle(
                                                  fontSize: 60,
                                                  color: Colors.indigo,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: AppButton(
                                    label: 'Finalizar venda',
                                    onPressed: controller.finishSale,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: 30,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      ChoiceChip(
                        label: Text('[ESC] Cancelar Venda'),
                        selected: false,
                        onSelected: (_) {
                          controller.cancelSale();
                        },
                      ),
                      SizedBox(width: 5),
                      ChoiceChip(
                        label: Text('[F3] Pesquisar Produto'),
                        selected: false,
                        onSelected: (_) {
                          controller.searchProduct();
                        },
                      ),
                      SizedBox(width: 5),
                      ChoiceChip(
                        label: Text('[F8] Inserir Quantidade'),
                        selected: false,
                        onSelected: (_) {
                          controller.requestQuantityFocus();
                        },
                      ),
                      SizedBox(width: 5),
                      ChoiceChip(
                        label: Text('[ENTER] Adicionar Produto'),
                        selected: false,
                        onSelected: (_) {
                          controller.addProductToSale();
                        },
                      ),
                      SizedBox(width: 5),
                      ChoiceChip(
                        label: Text('[F12] Finalizar Venda'),
                        selected: false,
                        onSelected: (_) {
                          controller.finishSale();
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
