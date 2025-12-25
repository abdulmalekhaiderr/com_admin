import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constant/app_root.dart';

abstract class ResePasswordController extends GetxController {

  checkPassword();
  goToSuccessResetPassword();

}
class RestPasswordControllerImp extends ResePasswordController{
  late TextEditingController password;
  late TextEditingController repassword;
@override
goToSuccessResetPassword(){
  Get.offAllNamed(AppRoot.successSignUp);
}
  @override
  checkPassword() {
    // TODO: implement checkPassword
    throw UnimplementedError();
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

}