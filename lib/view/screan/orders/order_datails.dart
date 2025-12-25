import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../controller/orders/order_datails_controller.dart';
import '../../../core/class/handing_data_view.dart';
import '../../../core/constant/app_color.dart';

class OrderDatails extends StatelessWidget {
  const OrderDatails({super.key});

  @override
  Widget build(BuildContext context) {
    OrderDatailsController controller = Get.put(OrderDatailsController());
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Order Datails",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: AppColor.secaundColor,
          ),
        ),
      ),

      body: Container(
        padding: EdgeInsets.symmetric(vertical: 10),
        child: ListView(
          children: [
            GetBuilder<OrderDatailsController>(
              builder: (controller) => HandingDataView(
                statusResquest: controller.statusRequest,
                widget: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Card(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Table(
                            children: [
                              TableRow(
                                children: [
                                  Text(
                                    "item",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: AppColor.secaundColor,
                                    ),
                                  ),
                                  Text(
                                    "QTY",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: AppColor.secaundColor,
                                    ),
                                  ),
                                  Text(
                                    "Price",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 18,
                                      color: AppColor.secaundColor,
                                    ),
                                  ),
                                ],
                              ),

                              ...List.generate(
                                controller.data.length,
                                (index) => TableRow(
                                  children: [
                                    Text(
                                      "${controller.data[index].itemName}",
                                      textAlign: TextAlign.center,
                                    ),
                                    Text(
                                      "${controller.data[index].countitem}",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(fontFamily: "sans"),
                                    ),
                                    Text(
                                      "${controller.data[index].itemPrice}",
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(vertical: 10),
                          child: Text(
                            "price tatol :${controller.orderModul.orderTotalprice!.toInt()} ",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColor.secaundColor,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
           if(controller.orderModul.orderType==0) Card(
              child: Container(
                child: ListTile(
                  title: Text(
                    "shinng address ",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColor.secaundColor,
                    ),
                  ),
                  subtitle: Text(
                    "${controller.orderModul.addressCity} ${controller.orderModul.addressStree}",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
         if(controller.orderModul.orderType==0)   Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              height: 300,
              width: double.infinity,
              child: Card(
                child: GoogleMap(
                  markers: controller.markers.toSet(),

                  mapType: MapType.normal,
                  initialCameraPosition: controller.cameraPosition!,
                  onMapCreated: (GoogleMapController controllermap) {
                    controller.Completercontroller!.complete(controllermap);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
