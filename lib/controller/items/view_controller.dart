import 'package:com_admin/core/constant/app_root.dart';
import 'package:com_admin/data/model/Items_model.dart';
import 'package:get/get.dart';
import '../../core/class/StatusResquest.dart';
import '../../core/functions/handlinDatacontroll.dart';
import '../../data/datasource/romet/items_data.dart';

class ItemsViewController extends GetxController{


  ItemsData itemData = ItemsData(Get.find());

  List<ItemsModel> data = [];

  StatusResquest statusRequest=StatusResquest.non;

  getData() async {
    // data.clear();
    statusRequest = StatusResquest.loading;
    update();
    var response = await itemData.get();
    print("=============================== Controller $response ") ;
    statusRequest = handlingData(response);
    print(" ===============????????????????????");
    if (StatusResquest.success == statusRequest) {
      print("stat ============= empty");
      List datalist=response['data'];
      ItemsViewController c=ItemsViewController();
      c.data;
      data.addAll(datalist.map((e)=>ItemsModel.fromJson(e)));
      // ItemsViewController c=ItemsViewController();
      // c.data;

    }
    else{
      statusRequest=  StatusResquest.failure;
    }
    update();
  }
 deleteData(id,nameimage){
    itemData.delete({"id":id.toString(),"nameimage":nameimage});
    data.removeWhere((e)=>e.itemId==id);
    update();
 }

 goToEdit(ItemsModel categorie){
    Get.toNamed(AppRoot.itemEdit,arguments: {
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

