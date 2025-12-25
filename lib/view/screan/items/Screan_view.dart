import 'package:cached_network_image/cached_network_image.dart';
import 'package:com_admin/controller/items/view_controller.dart';
import 'package:com_admin/core/class/handing_data_view.dart';
import 'package:com_admin/core/constant/app_root.dart';
import 'package:com_admin/link_api.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../core/functions/translation_data_base.dart';

class ItemsScreanView extends StatelessWidget {
  const ItemsScreanView({super.key});

  @override
  Widget build(BuildContext context) {
  ItemsViewController controller=  Get.put(ItemsViewController());
    return Scaffold(
      floatingActionButton: FloatingActionButton(onPressed: (){
        Get.toNamed(AppRoot.itemAdd);
      }, child: Icon(Icons.add)),
      appBar: AppBar(title: Text("items"),leading:IconButton(onPressed: (){
        Get.offAllNamed(AppRoot.homePage);
      }, icon: Icon(Icons.arrow_back)),),

      body: WillPopScope(
          onWillPop: (){
            return controller.myback();
          },
        child: GetBuilder<ItemsViewController>(
          builder: (controller) => HandingDataView(
            statusResquest: controller.statusRequest,
            widget: ListView.builder(
              itemCount: controller.data.length,
              itemBuilder: (context, index) => InkWell(
                onTap: (){
                  controller.goToEdit(controller.data[index]);
                },
                child: Card(
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Container(
                          padding: EdgeInsets.all(5),
                          child: CachedNetworkImage(
                            imageUrl:
                                "${AppLink.imageitems}/${controller.data[index].itemImage}",height:100,
                          ),
                        ),
                      ),
                      Expanded(flex: 3,
                        child: ListTile(
                          title: Text(
                            "${translationDataBase(controller.data[index].itemNameAr, controller.data[index].itemName)}",
                          ),
                          subtitle: Text("${translationDataBase(controller.data[index].categoriesNameAr, controller.data[index].categoriesName)}"),
                          trailing:
                         Row(
                           mainAxisSize: MainAxisSize.min,
                           children: [
                             IconButton(onPressed: (){

                               Get.defaultDialog(title: "تحذير",middleText: "اهل انت متاكد من حذف القسم ",onConfirm:(){
                                 controller.deleteData(controller.data[index].itemId, controller.data[index].itemImage);
                                 Get.back();

                               },onCancel: (){} );



                             }, icon: Icon(Icons.delete)),

                         ],)
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
