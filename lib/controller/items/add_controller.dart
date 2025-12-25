import 'dart:io';
import 'package:drop_down_list/drop_down_list.dart';
import 'package:com_admin/core/constant/app_root.dart';
import 'package:com_admin/core/functions/uploadfile.dart';
import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/class/StatusResquest.dart';
import '../../core/functions/handlinDatacontroll.dart';
import '../../core/functions/translation_data_base.dart';
import '../../data/datasource/romet/categories_data.dart';
import '../../data/datasource/romet/items_data.dart';
import '../../data/model/Categories_model.dart';
import '../categories/view_controller.dart';

class ItemsAddController extends GetxController {
  ItemsData itemsData = ItemsData(Get.find());

  late TextEditingController drowlisttext;
  late TextEditingController drowid;
  late TextEditingController name;
  late TextEditingController namear;
  late TextEditingController item_desc;
  late TextEditingController item_descAr;
  late TextEditingController item_count;
  late TextEditingController item_descount;
  late TextEditingController item_price;
  late TextEditingController item_cat;
  late TextEditingController item_catname;
List id=[];
  GlobalKey<FormState> globalKey = GlobalKey();

  List<SelectedListItem<CategoriesmodelList>> listSelect = [];
  File? file;

  StatusResquest statusRequest = StatusResquest.non;

  showOptionImage() {
    showButtomMenu(chooesImageCamera, chooesImageGallery);
  }

  chooesImageCamera() async {
    file = await imageUploadCamera();
    if (file == null) {
      Get.snackbar("warring", "please chooes file camera ");
    }
  }

  chooesImageGallery() async {
    file = await fileUploadGallery();
    if (file == null) {
      Get.snackbar("warring", "please chooes file gallery");
    }
    update();
  }

  addData() async {
    double? price=double.tryParse(item_price.text);
    print("price=========");
    print(price);
    Map data = {
      "name": name.text,
      "namear": namear.text,
      "desc": item_desc.text,
      "descar": item_descAr.text,
      "descount": item_descount.text,
      "itemprice": item_price.text,
      "count": item_count.text,
      "itemcat":item_cat.text,
      "data":DateTime.now().toString()
    };

print("========================= item_cat.text================");
print(item_cat.text);
print("========================end=================");
    if (globalKey.currentState!.validate()) {
      statusRequest = StatusResquest.loading;
      update();
      var response = await itemsData.add(data, file!);
      print("=============================== Controller $response ");
      statusRequest = handlingData(response);
      update();
      print(" ===============????????????????????");
      if (StatusResquest.success == statusRequest) {
        Get.offAllNamed(AppRoot.itemview);
        // ItemsAddController c=ItemsAddController();
      } else {
        statusRequest = StatusResquest.failure;
      }
    }
    update();
  }

  getdatafile() async {
    file = await fileUploadGallery();
    if (file == null) {
      Get.snackbar("warring", "please chooes file");
    }
    update();
  }

  getcategories() async {
    CategoriesData categoriesData = CategoriesData(Get.find());

    // data.clear();
    statusRequest = StatusResquest.loading;
    update();
    var response = await categoriesData.get();
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    print(" ===============????????????????????");
    if (StatusResquest.success == statusRequest) {
      print("stat ============= empty");
      List datalist = response['data'];
      List<CategoriesModel> data = [];
      data.addAll(datalist.map((e) => CategoriesModel.fromJson(e)));
      for (int i = 0; i < data.length; i++) {
        listSelect.add(
          SelectedListItem(
            data:CategoriesmodelList(name:  translationDataBase(
              data[i].categoriesNameAr,
              data[i].categoriesName,
            ), code: data[i].categoriesId!),
            isSelected: true,
          ),
        );


      }



      // CategoriesViewController c=Get.find();
      // c.data;
    } else {
      statusRequest = StatusResquest.failure;
    }
    update();
  }

  @override
  void onInit() {
    name = TextEditingController();
    namear = TextEditingController();
    item_desc = TextEditingController();
    item_descAr = TextEditingController();
    item_count = TextEditingController();
    item_descount = TextEditingController();
    item_price = TextEditingController();
    drowlisttext = TextEditingController();
    drowid = TextEditingController();
    item_cat = TextEditingController();
    item_catname = TextEditingController();
    getcategories();

    super.onInit();
  }
}
