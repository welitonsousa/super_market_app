import 'package:get/get.dart';
import 'package:w_vendas/repositories/product_repository.dart';
import 'package:w_vendas/repositories/sale_repository.dart';

import './sale_new_controller.dart';

class SaleNewBindings implements Bindings {
  @override
  void dependencies() {
    Get.put(ProductRepository(storage: Get.find()));
    Get.put(SaleRepository(storage: Get.find()));
    Get.put(SaleNewController(
      repository: Get.find(),
      saleRepository: Get.find(),
    ));
  }
}
