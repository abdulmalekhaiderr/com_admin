import 'dart:async';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../core/class/StatusResquest.dart';
import '../../core/functions/handlinDatacontroll.dart';
import '../../core/servicers/serivces.dart';
import '../../data/datasource/romet/orders/order_datauls_data.dart';
import '../../data/model/cartview_modul.dart';
import '../../data/model/orders_modul.dart';

class OrderDatailsController extends GetxController {
  OrderDatailsData orderDatailsData = OrderDatailsData(Get.find());

  List<cart_view_modul> data = [];

  StatusResquest statusRequest = StatusResquest.non;
  MySerivces mySerivces = Get.find();
  late OrderModul orderModul;

  List<Marker> markers = [];
  Completer<GoogleMapController>? Completercontroller;
  double? lat;
  double? long;
  CameraPosition? cameraPosition;

  initializData() {
    if (orderModul.orderType == 0) {
      cameraPosition = CameraPosition(
        target: LatLng(orderModul.addressLat!, orderModul.addressLong!),
        zoom: 10.4746,
      );
      markers.add(
        Marker(
          markerId: MarkerId("1"),
          position: LatLng(orderModul.addressLat!, orderModul.addressLong!),
        ),
      );
    }
  }

  getData() async {
    statusRequest = StatusResquest.loading;
    update();
    var response = await orderDatailsData.getData(
        mySerivces.sharedPreferences.getString("id"));
    print("=============================== Controller $response ");
    statusRequest = handlingData(response);
    update();
    print(" ===============????????????????????");
    if (StatusResquest.success == statusRequest) {
      print("stat ============= empty");
      if (response["status"] == "success") {
        List listdata = response["data"];
        // data.addAll(listdata.map((e) => cart_view_modul.fromJson(e)));
        print("=============== data datails =");
        print(data);
      } else {
        statusRequest = StatusResquest.failure;
      }
    }
    update();
  }

  @override
  void onInit() {
    orderModul = Get.arguments["orderModul"];
    initializData();
    getData();
    super.onInit();
  }
}
