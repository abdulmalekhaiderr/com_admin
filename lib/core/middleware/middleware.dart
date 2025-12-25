
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constant/app_root.dart';
import '../servicers/serivces.dart';

class MyMiddleware1 extends GetMiddleware{
  int?   get priority => 1;
  MySerivces mySerivces =Get.find();
  RouteSettings? redirect(String? route) {

if(mySerivces.sharedPreferences.getString("step") == "2") {
  return RouteSettings(name: AppRoot.homePage);
}if(mySerivces.sharedPreferences.getString("step") == "1") {
  return RouteSettings(name: AppRoot.login);
}
  }

}