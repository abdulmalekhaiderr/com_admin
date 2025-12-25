import 'dart:io';

import 'package:com_admin/core/constant/app_root.dart';
import 'package:com_admin/core/functions/uploadfile.dart';
import 'package:com_admin/data/datasource/romet/categories_data.dart';
import 'package:com_admin/data/model/Categories_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../core/class/StatusResquest.dart';
import '../../core/functions/handlinDatacontroll.dart';

class CategoriesEditController extends GetxController{

  CategoriesData categoriesData = CategoriesData(Get.find());

   TextEditingController? name;
   TextEditingController? namear;
  GlobalKey<FormState> globalKey =GlobalKey();

  CategoriesModel? categoriesModel;
 File? file;

  getdatafile() async{
    file= await fileUploadGallery();
    if(file==null){
      Get.snackbar("warring", "please chooes file");
    }
    update();
  }
  StatusResquest statusRequest=StatusResquest.non;

  getEdit() async {
    if(globalKey.currentState!.validate()){
      statusRequest = StatusResquest.loading;
      update();
      var response = await categoriesData.edit({
        "id":categoriesModel!.categoriesId.toString(),
        "name":name!.text,
        "namear":namear!.text,
        "imageold":categoriesModel!.categoriesImage
      },file);
      print("=============================== Controller $response ") ;
      statusRequest = handlingData(response);
      update();
      print(" ===============????????????????????");
      if (StatusResquest.success == statusRequest) {
        Get.offAllNamed(AppRoot.Categoriesview);

        CategoriesEditController c=Get.find();
      }
      else{
        statusRequest=  StatusResquest.failure;
      }
    }
    update();
  }


  @override
  void onInit() {

    name= TextEditingController();
    namear= TextEditingController();
    print("name        $namear");
    categoriesModel=Get.arguments["categorie"];
    name!.text=categoriesModel!.categoriesName!;
    namear!.text=categoriesModel!.categoriesNameAr!;

    super.onInit();
  }
}

