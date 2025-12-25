import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constant/app_root.dart';

abstract class SuccessPasswordController extends GetxController {
  resetPassword();
  goToLogin();
}
class SuccessPasswordControllerImp extends SuccessPasswordController{
  late TextEditingController password;
  late TextEditingController repassword;

  @override
  resetPassword() {
  }
  @override
  void onInit() {
    password=TextEditingController();
    repassword=TextEditingController();
    super.onInit();
  }
  @override
  void dispose() {
    password.dispose();
    repassword.dispose();
    super.dispose();
  }

  @override
  goToLogin() {
    Get.offNamed(AppRoot.login);
  }

}