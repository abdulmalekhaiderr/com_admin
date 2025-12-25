import 'package:get/get.dart';

import '../servicers/serivces.dart';

translationDataBase(columAr, columEn){
  MySerivces mySerivces=Get.find();
  if(mySerivces.sharedPreferences.getString("lang") =="ar"){

    return columAr;
  }else{
    return columEn;
  }


}