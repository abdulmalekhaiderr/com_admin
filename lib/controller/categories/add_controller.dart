import 'dart:io';

import 'package:com_admin/core/constant/app_root.dart';
import 'package:com_admin/core/functions/uploadfile.dart';
import 'package:com_admin/data/datasource/romet/categories_data.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../core/class/StatusResquest.dart';
import '../../core/functions/handlinDatacontroll.dart';

class CategoriesAddController extends GetxController{

  CategoriesData categoriesData = CategoriesData(Get.find());

  late TextEditingController name;
 late TextEditingController namear;
 GlobalKey<FormState> globalKey =GlobalKey();


File? file;
  StatusResquest statusRequest=StatusResquest.non;

  getData() async {

    Map data ={
      "name":name.text,
      "namear":namear.text,
    };


    if(globalKey.currentState!.validate()){
      statusRequest = StatusResquest.loading;
      update();
      var response = await categoriesData.add(data,file!);
      print("=============================== Controller $response ") ;
      statusRequest = handlingData(response);
      update();
      print(" ===============????????????????????");
      if (StatusResquest.success == statusRequest) {
        Get.offAllNamed(AppRoot.Categoriesview);
       // CategoriesAddController c=CategoriesAddController();
      }
      else{
        statusRequest=  StatusResquest.failure;
      }
    }
    update();
  }


  getdatafile() async{
    file= await fileUploadGallery();
    if(file==null){
      Get.snackbar("warring", "please chooes file");
    }
    update();
  }



  @override
  void onInit() {
  name=TextEditingController();
  namear=TextEditingController();
    super.onInit();
  }
}

