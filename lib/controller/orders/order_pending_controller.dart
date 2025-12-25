import 'package:get/get.dart';
import '../../core/class/StatusResquest.dart';
import '../../core/functions/handlinDatacontroll.dart';
import '../../core/servicers/serivces.dart';
import '../../data/datasource/romet/orders/pending_data.dart';
import '../../data/model/orders_modul.dart';

class OrdersPendingController extends GetxController{
  PendingData pendingData = PendingData(Get.find());

  List<OrderModul> data = [];

  StatusResquest statusRequest=StatusResquest.non;


MySerivces mySerivces =Get.find();

String  printOrderPayment(val)
{
  if(val==0){
    return "cach on delivery";
  }else{
    return "cart payment";
  }



}
String printOrderDelivery(val)
{
  if(val==0){
    return "delivery";
  }else{
    return "revice";
  }


}
String printOrderstatus(val)
{
  if(val==0){
    return "pending  Approval ";
  }
  else if(val ==1){
    return " The Order is being Prepared";
  }
  else if(val ==2){
    return " On the Way";
  }
  else{
    return "Archive";
  }


}


  getData() async {
    data.clear();
    statusRequest = StatusResquest.loading;
    update();
    var response = await pendingData.getData();
    print("=============================== Controller  dd $response ") ;
    statusRequest = handlingData(response);
      update();
      print(" ===============????????????????????");
    if (StatusResquest.success == statusRequest) {
      print("stat ============= empty");
      if(response["status"]== "success"){
        List listData=response['data'];
        data.addAll(listData.map((e)=>OrderModul.fromJson(e)));

      }
      else{
        statusRequest=  StatusResquest.failure;
      }
    }
    update();
  }


  getApprove1(orderid, userid) async {
    data.clear();
    print("============userid=$userid");
    statusRequest = StatusResquest.loading;
    update();
    var response = await pendingData.getApprove(
       orderid, userid, );
    print("=============================== Controller  dd $response ") ;
    statusRequest = handlingData(response);
    update();
    print(" ===============????????????????????");
    if (StatusResquest.success == statusRequest) {
      print("stat ============= empty");
      if(response["status"]== "success"){
        print("approve=========");
        getData();
      }
      else{
        statusRequest=  StatusResquest.failure;
      }
    }
    update();
  }
  
  refeshOrder(){
  getData();
  }


  @override
  void onInit() {
  getData();
  super.onInit();
  }
}