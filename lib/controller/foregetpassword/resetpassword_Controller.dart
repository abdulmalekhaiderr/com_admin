// // import 'package:e_commercer_shopping/core/class/StatusResquest.dart';
// // import 'package:e_commercer_shopping/core/constant/app_root.dart';
// // import 'package:e_commercer_shopping/core/functions/handlinDatacontroll.dart';
// // import 'package:e_commercer_shopping/data/datasource/romet/auth/login_data.dart';
// // import 'package:e_commercer_shopping/data/datasource/romet/forgetpassword/resetpassword_data.dart';
// // import 'package:e_commercer_shopping/data/datasource/romet/forgetpassword/resetpassword_data.dart';
// // import 'package:flutter/cupertino.dart';
// // import 'package:get/get.dart';
//
// abstract class ResetPasswordController extends GetxController {
//   pageHome();
//   pageSignUp();
//   goToForgetPassword();
// }
//
// class ResetPasswordControllerImp extends ResetPasswordController{
//   String? email ;
//   late TextEditingController password ;
//   late TextEditingController repassword ;
//   GlobalKey<FormState> globalKey =GlobalKey<FormState>();
//   bool isShowpassowrd=true;
//   ResetpasswordData resetpasswordData =ResetpasswordData(Get.find());
//   StatusResquest statusResquest =StatusResquest.non;
//   showPassowrd(){
//     isShowpassowrd=isShowpassowrd==true?false:true;
//     update();
//   }
//
//   @override
//   pageHome()async {
//    if(repassword.text !=password.text){
//      return Get.defaultDialog(title: 'warning',middleText:" not password match");
//    }
//     if(globalKey.currentState!.validate()) {
//       statusResquest=StatusResquest.loading;
//       update();
//       var respons=await resetpasswordData.postData(email!, password.text );
//       statusResquest= handlingData(respons);
//       if(StatusResquest.success==statusResquest){
//
//         if(respons["status"]=="success"){
//           print("===================     successs");
//           // data.addAll(respons["data"] );
//           Get.offAllNamed(AppRoot.successPassword);
//         }
//         else{
//           Get.defaultDialog( title: "warring" ,middleText:"not email not find email  uncurrect  " );
//           statusResquest= StatusResquest.failure;
//         }
//         update();
//
//       }else{}
//
//       //
//
//
//     }
//     // Get.toNamed();
//   }
//
//   @override
//   pageSignUp() {
//     Get.toNamed(AppRoot.signUp);
//   }
//   @override
//   void onInit() {
//     password=TextEditingController();
//     repassword=TextEditingController();
//     email=Get.arguments["email"];
//     super.onInit();
//   }
// @override
//   void dispose() {
// password.dispose();
// password.dispose();
//
// super.dispose();
//   }
//   @override
//   goToForgetPassword() {
//     Get.toNamed(AppRoot.forgetPassword);
//   }
// }
