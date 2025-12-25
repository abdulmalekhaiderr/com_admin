import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../core/constant/app_root.dart';

abstract class ForgetPasswordController extends GetxController {
  goToCheckEmail();
  goToVerfiy();
}

class ForgetPasswordControllerImp extends ForgetPasswordController{

   late TextEditingController  email;

   @override
   goToCheckEmail() {
     // TODO: implement goToCheckEmail
     throw UnimplementedError();
   }

   @override
   goToVerfiy() {
     Get.offNamed(AppRoot.verfiyCode);

   }
  @override
  void onInit() {
   email=TextEditingController();
    super.onInit();
  }
  @override
  void dispose() {
email.dispose();
super.dispose();
  }





}
