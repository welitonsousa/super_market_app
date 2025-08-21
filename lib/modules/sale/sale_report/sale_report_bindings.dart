import 'package:get/get.dart';
import './sale_report_controller.dart';

class SaleReportBindings implements Bindings {
    @override
    void dependencies() {
        Get.put(SaleReportController());
    }
}