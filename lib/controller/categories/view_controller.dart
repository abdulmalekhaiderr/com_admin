import 'package:com_admin/core/constant/app_root.dart';
import 'package:com_admin/data/datasource/romet/categories_data.dart';
import 'package:com_admin/data/model/Categories_model.dart';
import 'package:get/get.dart';

import '../../core/class/StatusResquest.dart';
import '../../core/functions/handlinDatacontroll.dart';

class CategoriesViewController extends GetxController{


  CategoriesData categoriesData = CategoriesData(Get.find());

  List<CategoriesModel> data = [];

  StatusResquest statusRequest=StatusResquest.non;

  getData() async {
    // data.clear();
    statusRequest = StatusResquest.loading;
    update();
    var response = await categoriesData.get();
    print("=============================== Controller $response ") ;
    statusRequest = handlingData(response);
    print(" ===============????????????????????");
    if (StatusResquest.success == statusRequest) {
      print("stat ============= empty");
      List datalist=response['data'];
      CategoriesViewController c=CategoriesViewController();
      c.data;
      data.addAll(datalist.map((e)=>CategoriesModel.fromJson(e)));
      // CategoriesViewController c=CategoriesViewController();
      // c.data;

    }
    else{
      statusRequest=  StatusResquest.failure;
    }
    update();
  }
 deleteData(id,nameimage){
    categoriesData.delete({"id":id.toString(),"nameimage":nameimage});
    data.removeWhere((e)=>e.categoriesId==id);
    update();
 }

 goToEdit(CategoriesModel categorie){
    Get.toNamed(AppRoot.Categoriesedit,arguments: {
      "categorie":categorie,
    });

 }
  myback(){
    Get.offAllNamed(AppRoot.homePage);
    return Future.value(false);
  }


  @override
  void onInit() {
    getData();
    super.onInit();
  }
}

