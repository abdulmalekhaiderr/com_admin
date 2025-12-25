import 'dart:ui';


import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

import '../constant/apptheme.dart';
import '../functions/notification.dart';
import '../servicers/serivces.dart';
class ChangLacolController extends GetxController{
 Locale? languag;
 MySerivces mySerivces =Get.find();
 ThemeData appTheme=themeEnglish;

 changeLocal(String langcode){
   Locale locale =Locale(langcode);
   mySerivces.sharedPreferences.setString("lang", langcode);
   appTheme=langcode =='ar'?themeArabc:themeEnglish;
   Get.updateLocale(locale);
 }

 requestPerLocation() async{

   bool serviceEnabled;
   LocationPermission permission;
   serviceEnabled = await Geolocator.isLocationServiceEnabled();
   if (!serviceEnabled) {

     return Get.snackbar("تنبية ", " الرجاء تشغيل خدمة تحديد  الموقع ");

   }

   permission = await Geolocator.checkPermission();
   if (permission == LocationPermission.denied) {
     permission = await Geolocator.requestPermission();
     if (permission == LocationPermission.denied) {
       return  Get.snackbar("تنبية ", " الرجاء اعطاء  صلاحيات  الموقع للتطبيق  ");
     }
   }

   if (permission == LocationPermission.deniedForever) {
     // Permissions are denied forever, handle appropriately.
     return Get.snackbar("تنبية ", " لا يمكن استخدام التطبيق من دون اللوكيشين  ");
   }

 }

  @override
  void onInit() {
    requestPermissionNotification();
    fcmconfig();
   requestPerLocation();

    String? sharedPreferLang
    =mySerivces.sharedPreferences.getString("lang");
     if(sharedPreferLang== 'ar'){
       languag= const Locale('ar');
       appTheme=themeArabc;
     }else if(sharedPreferLang== 'en'){
       languag= const Locale('en');
       appTheme=themeEnglish;
     }
     else{
       languag=Locale(Get.deviceLocale!.languageCode);
       appTheme=themeEnglish;
     }
    super.onInit();
  }

}