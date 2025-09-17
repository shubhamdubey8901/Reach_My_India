import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoadingOverlayViewModel extends GetxController {
  var isLoading = false.obs;

  void showLoading() => isLoading.value = true;
  void hideLoading() => isLoading.value = false;
}