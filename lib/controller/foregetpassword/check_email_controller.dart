import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../core/class/StatusResquest.dart';
import '../../core/constant/app_root.dart';
import '../../core/functions/handlinDatacontroll.dart';

abstract class CheckEmailController extends GetxController {
  pageHome();
  pageSignUp();
  goToForgetPassword();
}

class CheckEmailControllerImp extends CheckEmailController{
  late TextEditingController email ;
  late TextEditingController password ;
  GlobalKey<FormState> globalKey=GlobalKey<FormState>();
  bool isShowpassowrd=true;
  // CheckemailData checkemailData =CheckemailData(Get.find());

  StatusResquest statusResquest =StatusResquest.non;
  showPassowrd(){
    isShowpassowrd=isShowpassowrd==true?false:true;
    update();
  }

  @override
  pageHome()async {

    if(globalKey.currentState!.validate()) {
      statusResquest=StatusResquest.loading;
      update();
      // var respons=await checkemailData.postData(email.text );
      // statusResquest= handlingData(respons);
      // if(StatusResquest.success==statusResquest){
      //
      //   if(respons["status"]=="success"){
      //     // data.addAll(respons["data"] );
      //     Get.offAllNamed(AppRoot.verfiyCode,arguments: {
      //       "email":email.text
      //     });
      //   }
      //   else{
      //     Get.defaultDialog( title: "warring" ,middleText:"not email not find email  uncurrect  " );
      //     statusResquest= StatusResquest.failure;
      //   }
      //   update();
      //
      // }else{}

      //


    }
    // Get.toNamed();
  }

  @override
  pageSignUp() {
    Get.toNamed(AppRoot.signUp);
  }
  @override
  void onInit() {
    email=TextEditingController();
    password=TextEditingController();
  globalKey;
    super.onInit();
  }
@override
  void dispose() {
   email.dispose();
   password.dispose();
    super.dispose();
  }
  @override
  goToForgetPassword() {
    Get.toNamed(AppRoot.forgetPassword);
  }
}
