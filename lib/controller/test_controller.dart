// import 'package:get/get.dart';
// import '../core/class/StatusResquest.dart';
// import '../core/functions/handlinDatacontroll.dart';
// import '../data/datasource/romet/test_data.dart';
//
// class TestController extends GetxController {
//   TestData testData = TestData(Get.find());
//
//   List data = [];
//
//   StatusResquest statusRequest=StatusResquest.non;
//
//   getData() async {
//     statusRequest = StatusResquest.loading;
//     update();
//     var response = await testData.getData();
//     print("=============================== Controller $response ") ;
//     statusRequest = handlingData(response);
//     update();
//     print(" ===============????????????????????");
//     if (StatusResquest.success == statusRequest) {
//       print("stat ============= empty");
//      if(response["status"]== "success"){
//        data.addAll(response['data']);
//      }
//      else{
//      statusRequest=  StatusResquest.failure;
//      }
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