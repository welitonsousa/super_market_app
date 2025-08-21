import 'package:flutter/material.dart';
import 'package:get/get.dart';

sealed class AppSnackbar {
  static void success({String? message}) {
    Get.snackbar(
      '',
      '',
      titleText: Text(
        'Sucesso',
        style: const TextStyle(fontSize: 25, color: Colors.white),
      ),
      messageText: Text(
        message ?? '',
        style: const TextStyle(fontSize: 25, color: Colors.white),
      ),
      backgroundColor: Colors.green,
      colorText: Colors.white,
    );
  }

  static void error({String? message}) {
    Get.snackbar(
      '',
      '',
      titleText: Text(
        'Ops...',
        style: const TextStyle(fontSize: 25, color: Colors.white),
      ),
      messageText: Text(
        message ?? 'Algo deu errado',
        style: const TextStyle(fontSize: 25, color: Colors.white),
      ),
      backgroundColor: Colors.red,
      colorText: Colors.white,
    );
  }
}
