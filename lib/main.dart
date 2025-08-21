import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:w_vendas/core/bindings/app_bindings.dart';
import 'package:w_vendas/routes/get_pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      getPages: appGetPages,
      initialRoute: AppPages.HOME,
      initialBinding: AppBindings(),
      debugShowCheckedModeBanner: false,
    );
  }
}
