import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/class/StatusResquest.dart';
import '../../core/constant/app_root.dart';
import '../../core/functions/handlinDatacontroll.dart';

abstract class SignUpController extends GetxController {
  pageHome();
 goToLogin();
  goToverfiyCodeSign();
}

class SignUpControllerImp extends SignUpController {
  late TextEditingController email;
  late TextEditingController password;
  late TextEditingController username;
  late TextEditingController phone;
  GlobalKey<FormState> globalKey =GlobalKey<FormState>();

  // SignUpData signUpData =SignUpData(Get.find());
 StatusResquest statusResquest =StatusResquest.non;
 List data=[];
  @override
  goToLogin() {
    Get.offNamed(AppRoot.login);
  }

  @override
  goToverfiyCodeSign() async {
    if(globalKey.currentState!.validate()){
      statusResquest=StatusResquest.loading;
      // update();
     
     // var respons=await signUpData.postData(username.text, email.text, password.text, phone.text);
     //  print("+++++++++ after load $statusResquest");
     //   statusResquest= handlingData(respons);
     //  print("+++++++++ after load $statusResquest");
      // if(StatusResquest.success==statusResquest){
      //
      //    // if(respons["status"]=="success"){
      //    //   // data.addAll(respons["data"] );
      //    //   Get.offNamed(AppRoot.verfiyCodeSignUp, arguments: {
      //    //     "email":email.text
      //    //   });
      //    // }
      //    else{
      //      Get.defaultDialog( title: "warring" ,middleText:"phone number  Or email already Exists " );
      //      statusResquest= StatusResquest.failure;
      //    }
      //   update();
      //
      // }
      // else{}

     //


    }
  }

  @override
  void onInit() {
    email = TextEditingController();
    username = TextEditingController();
    phone = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  void dispose() {
    email.dispose();
    username.dispose();
    phone.dispose();
    password.dispose();
    super.dispose();
  }

  @override
  pageHome() {
    // TODO: implement pageHome
    throw UnimplementedError();
  }
}
