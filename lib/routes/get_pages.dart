// ignore_for_file: constant_identifier_names

import 'package:get/route_manager.dart';
import 'package:w_vendas/modules/home/home_page.dart';
import 'package:w_vendas/modules/product/product_form/product_form_bindings.dart';
import 'package:w_vendas/modules/product/product_form/product_form_page.dart';
import 'package:w_vendas/modules/product/product_list/product_list_bindings.dart';
import 'package:w_vendas/modules/product/product_list/product_list_page.dart';
import 'package:w_vendas/modules/sale/sale_new/sale_new_bindings.dart';
import 'package:w_vendas/modules/sale/sale_new/sale_new_page.dart';
import 'package:w_vendas/modules/sale/sale_report/sale_report_bindings.dart';
import 'package:w_vendas/modules/sale/sale_report/sale_report_page.dart';

sealed class AppPages {
  static const HOME = '/home';
  static const SALE_NEW = '/sale/new';
  static const SALE_REPORT = '/sale/report';
  static const PRODUCT_LIST = '/product/list';
  static const PRODUCT_FORM = '/product/form';
}

final appGetPages = [
  GetPage(
    name: AppPages.HOME,
    page: () => HomePage(),
  ),
  GetPage(
    name: AppPages.SALE_NEW,
    page: () => SaleNewPage(),
    binding: SaleNewBindings(),
  ),
  GetPage(
    name: AppPages.SALE_REPORT,
    page: () => SaleReportPage(),
    binding: SaleReportBindings(),
  ),
  GetPage(
      name: AppPages.PRODUCT_FORM,
      page: () => ProductFormPage(),
      binding: ProductFormBindings()),
  GetPage(
    name: AppPages.PRODUCT_LIST,
    page: () => ProductListPage(),
    binding: ProductListBindings(),
  ),
];
