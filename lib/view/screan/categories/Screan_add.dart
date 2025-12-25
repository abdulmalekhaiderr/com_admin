import 'package:com_admin/controller/categories/view_controller.dart';
import 'package:com_admin/core/class/handing_data_view.dart';
import 'package:com_admin/core/constant/app_color.dart';
import 'package:com_admin/core/constant/app_root.dart';
import 'package:com_admin/core/functions/validinput.dart';
import 'package:com_admin/core/shared/couston_button.dart';
import 'package:com_admin/core/shared/custom_text_From_global.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../controller/categories/add_controller.dart';
import '../../../core/functions/uploadfile.dart';

class CategoriesScreanAdd extends StatelessWidget {
  const CategoriesScreanAdd({super.key});

  @override
  Widget build(BuildContext context) {
    CategoriesAddController controller =Get.put(CategoriesAddController());
    return Scaffold(
      appBar:  AppBar(
        title: Text("Add Categories"),
      ),

      body: GetBuilder<CategoriesAddController>(
         builder:  (controller)=> HandingDataView(statusResquest: controller.statusRequest,
           widget: Container(
            padding: EdgeInsets.symmetric(horizontal: 10 ,vertical: 10),
            child: Form(
              key: controller.globalKey,
              child: ListView(
                children: [
                  CustomTextformGlobal(hintText: "categories name",
                      labletext: "categories name",
                      iconData: Icons.near_me,
                      controller:controller.name ,
                      validator: (val){
                    return validInput(val: val,min: 1,max: 50,type: "");
                      },
                      isnumber: false),
                  CustomTextformGlobal(hintText: "categories name (arabic) ",
                      labletext: "categories name (arabic) ",
                      iconData: Icons.near_me,
                      controller:controller.namear ,
                      validator: (val){
                        return validInput(val: val,min: 1,max: 50,type: "");
                      },
                      isnumber: false),



                  Container(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: MaterialButton(
                        color: AppColor.secaundColor2,
                        textColor: AppColor.secaundColor,
                        onPressed: (){
controller.getdatafile();
                        },child: Text(" Chooes  categories image"),)),
                  if (controller.file!=null)Container(
                      height: 150,
                      child: Image.file(controller.file!)),
                  CustomButton(textButtom: "اضافة ", onPessed:(){
                    controller.file!=null?
                      controller.getData()
                    :
                    Get.snackbar("warring", "please chooes file");
                  } )
                ],
              ),
            ),
                   ),
         ),
      ),

    );
  }
}
