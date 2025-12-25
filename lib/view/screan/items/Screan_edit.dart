import 'package:com_admin/core/class/handing_data_view.dart';
import 'package:com_admin/core/constant/app_color.dart';
import 'package:com_admin/core/functions/validinput.dart';
import 'package:com_admin/core/shared/couston_button.dart';
import 'package:com_admin/core/shared/custom_text_From_global.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../controller/items/edit_controller.dart';
import '../../../core/functions/dropdown_list_search.dart';

class ItemsScreanEdit extends StatelessWidget {
  const ItemsScreanEdit({super.key});

  @override
  Widget build(BuildContext context) {
    ItemsEditController controller = Get.put(ItemsEditController());
    return Scaffold(
      appBar: AppBar(title: Text("edit Items 1")),

      body: GetBuilder<ItemsEditController>(
        builder: (controller) => HandingDataView(
          statusResquest: controller.statusRequest,
          widget: Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Form(
              key: controller.globalKey,
              child: ListView(
                children: [
                  CustomTextformGlobal(
                    hintText: "items name",
                    labletext: "items name",
                    iconData: Icons.near_me,
                    controller: controller.name,
                    validator: (val) {
                      return validInput(val: val, min: 1, max: 30, type: "");
                    },
                    isnumber: false,
                  ),
                  CustomTextformGlobal(
                    hintText: "items name (arabic) ",
                    labletext: "items name (arabic) ",
                    iconData: Icons.near_me,
                    controller: controller.namear,
                    validator: (val) {
                      return validInput(val: val, min: 1, max: 30, type: "");
                    },
                    isnumber: false,
                  ),
                  CustomTextformGlobal(
                    hintText: "items desc",
                    labletext: "items desc",
                    iconData: Icons.near_me,
                    controller: controller.item_desc,
                    validator: (val) {
                      return validInput(val: val, min: 1, max: 300, type: "");
                    },
                    isnumber: false,
                  ),
                  CustomTextformGlobal(
                    hintText: "items descAr ",
                    labletext: "items descAr (arabic) ",
                    iconData: Icons.near_me,
                    controller: controller.item_descAr,
                    validator: (val) {
                      return validInput(val: val, min: 1, max: 300, type: "");
                    },
                    isnumber: false,
                  ),
                  CustomTextformGlobal(
                    hintText: "items  descount",
                    labletext: "items descount",
                    iconData: Icons.near_me,
                    controller: controller.item_descount,
                    validator: (val) {
                      return validInput(val: val, min: 1, max: 30, type: "");
                    },
                    isnumber: true,
                  ),
                  CustomTextformGlobal(
                    hintText: "items price ",
                    labletext: "items price ",
                    iconData: Icons.near_me,
                    controller: controller.item_price,
                    validator: (val) {
                      return validInput(val: val, min: 1, max: 30, type: "");
                    },
                    isnumber: true,
                  ),
                  CustomTextformGlobal(
                    hintText: "items conut ",
                    labletext: "items count",
                    iconData: Icons.near_me,
                    controller: controller.item_count,
                    validator: (val) {
                      return validInput(val: val, min: 1, max: 30, type: "");
                    },
                    isnumber: true,
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: MaterialButton(
                      color: AppColor.secaundColor2,
                      textColor: AppColor.secaundColor,
                      onPressed: () {
                        controller.showOptionImage();
                      },
                      child: Text(" Chooes  items image"),
                    ),
                  ),
                  RadioListTile(
                    title: Text("handing"),
                    value: "0",
                    groupValue: controller.activ,
                    onChanged: (val) {
                      controller.changActiveItme(val);
                    },
                  ),
                  RadioListTile(
                    title: Text("active"),

                    value: "1",
                    groupValue: controller.activ,
                    onChanged: (val) {
                      controller.changActiveItme(val);
                    },
                  ),
                  // DropDownListSearch(title: 'اختر القسام ',datalist: controller.listSelect ,
                  //   dropdownName: controller.item_catname,
                  //   dropdownID: controller.item_cat,
                  // ),
                  // Container(
                  //     height: 150,
                  //     child: Image.file(controller.file!)),
                  CustomButton(
                    textButtom: "اضافة ",
                    onPessed: () {
                      controller.getEdit();
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
