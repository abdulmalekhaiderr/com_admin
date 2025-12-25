import 'package:com_admin/data/datasource/romet/auth/login_data.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../core/class/StatusResquest.dart';
import '../../core/constant/app_root.dart';
import '../../core/functions/handlinDatacontroll.dart';
import '../../core/servicers/serivces.dart';


abstract class LoginController extends GetxController {
  pageHome();

  pageSignUp();

  goToForgetPassword();
}

class LoginControllerImp extends LoginController {
  late TextEditingController email;

  late TextEditingController password;

  GlobalKey<FormState> globalKey = GlobalKey<FormState>();
  bool isShowpassowrd = true;
  LoginData loginData = LoginData(Get.find());
  MySerivces mySerivces = Get.find();
  StatusResquest statusResquest = StatusResquest.non;

  showPassowrd() {
    isShowpassowrd = isShowpassowrd == true ? false : true;
    update();
  }
  //
  @override
  pageHome() async {
    if (globalKey.currentState!.validate()) {
      statusResquest = StatusResquest.loading;
      update();
      var respons = await loginData.postData(email.text, password.text);
      statusResquest = handlingData(respons);
      if (StatusResquest.success == statusResquest) {
        if (respons["status"] == "success") {
            if(respons["data"]['admin_approve']==1){
              print("=====================else${respons["data"]['admin_approve']}");
              // data.addAll(respons["data"] );
              mySerivces.sharedPreferences.setString('id',respons["data"]['admin_id'].toString() );
              String deliverid=  mySerivces.sharedPreferences.getString('id')!;
              print("=============admin==========" );
              print(deliverid );
              mySerivces.sharedPreferences.setString('username',respons["data"]['admin_name'] );
              mySerivces.sharedPreferences.setString('phone',respons["data"]['admin_phone'].toString() );
              mySerivces.sharedPreferences.setString('email',respons["data"]['admin_email'] );
              mySerivces.sharedPreferences.setString('step','2' );
              // ================================ notification ==========================
              // FirebaseMessaging.instance.subscribeToTopic("admin");
              // FirebaseMessaging.instance.subscribeToTopic("admin$deliverid");

              Get.offNamed(AppRoot.homeScrean);
              print("=====================after${respons["data"]}");

            }else{
              print("else=====================else");
              Get.offNamed(AppRoot.verfiyCodeSignUp,arguments: {
                "email":email.text
              });
            }
            update();
        } else {
          Get.defaultDialog(
            title: "warring",
            middleText: "not email not find email  uncurrect  ",
          );
          statusResquest = StatusResquest.failure;
        }
        update();
      } else {}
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
    pageHome();
    // FirebaseMessaging.instance.getToken().then((onValue){
    //
    //   print("========================");
    //   print(onValue);
    //   print("========================");
    //
    //   String? token= onValue;
    // });
    email = TextEditingController();
    password = TextEditingController();
    super.onInit();
  }

  @override
  goToForgetPassword() {
    Get.toNamed(AppRoot.forgetPassword);
  }
}
