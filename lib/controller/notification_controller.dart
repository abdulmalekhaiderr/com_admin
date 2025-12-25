// import 'package:e_commercer_shopping/core/servicers/serivces.dart';
// import 'package:e_commercer_shopping/data/datasource/romet/notification_data.dart';
// import 'package:get/get.dart';
//
// import '../core/class/StatusResquest.dart';
// import '../core/functions/handlinDatacontroll.dart';
//
// class NotificationController extends GetxController{
//   NotificationData notificationData =NotificationData(Get.find());
//
//
//   List data = [];
// MySerivces mySerivces =Get.find();
//   StatusResquest statusRequest=StatusResquest.non;
//
//   getData() async {
//     statusRequest = StatusResquest.loading;
//     update();
//     var response = await notificationData.getData(mySerivces.sharedPreferences.getString("id"));
//     print("=============================== Controller $response ") ;
//     statusRequest = handlingData(response);
//     print(" ===============????????????????????");
//     if (StatusResquest.success == statusRequest) {
//       print("stat ============= empty");
//       if(response["status"]== "success"){
//         data.addAll(response['data']);
//
//       }
//       else{
//         statusRequest=  StatusResquest.failure;
//       }
//     }
//     update();
//   }
//
//   @override
//   void onInit() {
//     getData();
//     super.onInit();
//   }
// }