import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:mask/mask.dart';
import 'package:w_vendas/core/extensions/double_ext.dart';
import 'package:w_vendas/core/widgets/app_big_form_field.dart';
import 'package:w_vendas/core/widgets/app_button.dart';
import 'package:w_vendas/core/widgets/app_snackbar.dart';
import 'package:w_vendas/models/enums/payment_type_enum.dart';

class FinishSaleDialog extends StatefulWidget {
  final double totalSale;
  final void Function(PaymentTypeEnum) onConfirm;

  const FinishSaleDialog({
    super.key,
    required this.totalSale,
    required this.onConfirm,
  });

  @override
  State<FinishSaleDialog> createState() => _FinishSaleDialogState();
}

class _FinishSaleDialogState extends State<FinishSaleDialog> {
  double change = 0.0;

  final controllerReceived = TextEditingController();
  PaymentTypeEnum paymentType = PaymentTypeEnum.cash;

  @override
  void initState() {
    controllerReceived.text = widget.totalSale.displayPrice();
    super.initState();
  }

  @override
  void dispose() {
    controllerReceived.dispose();
    super.dispose();
  }

  void finish() {
    if (change < 0) {
      return AppSnackbar.error(
          message:
              'Valor recebido menor que o total da venda. Por favor, verifique.');
    }
    Get.back();
    widget.onConfirm(paymentType);
  }

  @override
  Widget build(BuildContext context) {
    return CallbackShortcuts(
      bindings: {
        LogicalKeySet(LogicalKeyboardKey.f12): finish,
        LogicalKeySet(LogicalKeyboardKey.enter): finish,
        SingleActivator(LogicalKeyboardKey.keyS, control: true): finish,
      },
      child: Dialog(
        child: Container(
          padding: const EdgeInsets.all(20),
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  'Total a pagar: ${widget.totalSale.displayPrice()}',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 30),
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Forma de pagamento',
                style: TextStyle(fontSize: 20),
              ),
              SizedBox(height: 10),
              Wrap(
                runSpacing: 10,
                spacing: 8,
                children: [
                  ...PaymentTypeEnum.values.map(
                    (e) => ChoiceChip(
                      label: Text(e.name),
                      selected: paymentType == e,
                      onSelected: (_) {
                        setState(() {
                          paymentType = e;
                        });
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              AppBigFormField(
                label: 'Valor recebido',
                inputFormatters: [Mask.money()],
                controller: controllerReceived,
                onChanged: (e) {
                  final value = e.toPrice();
                  change = value - widget.totalSale;
                  setState(() {});
                },
              ),
              SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: Card(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Visibility(
                            visible: change >= 0,
                            replacement: Text(
                              'Falta: ${(change * -1).displayPrice()}',
                              style: TextStyle(fontSize: 40, color: Colors.red),
                            ),
                            child: Text(
                              'Troco: ${change.displayPrice()}',
                              style:
                                  TextStyle(fontSize: 40, color: Colors.green),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30),
              Row(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  AppButton(
                    label: 'Cancelar',
                    onPressed: Get.back,
                    color: Colors.red,
                  ),
                  AppButton(
                    label: 'Finalizar',
                    onPressed: finish,
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
