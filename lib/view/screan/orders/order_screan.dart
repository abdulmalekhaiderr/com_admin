import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import '../../../controller/orders/order_screan_controller.dart';
import '../../../controller/orders/order_pending_controller.dart';
import '../../../core/constant/app_color.dart';
import '../../widget/orderwidget/custom_bottom_appbar_order.dart';


class OdersScrean extends StatelessWidget {
  const OdersScrean({super.key});

  @override
  Widget build(BuildContext context) {
    OrderScreanControllerImp controllerImp = Get.put(OrderScreanControllerImp());
    OrdersPendingController controllerorder = Get.put(OrdersPendingController());
    return GetBuilder<OrderScreanControllerImp>(
      builder: (controller) => Scaffold(
appBar: AppBar(title: Text("orders"),),
        bottomNavigationBar: const CustomBottomAppbarOrder(),

        //
        body:
          controller.listPage.elementAt(controller.currentpage),

      ),
    );
  }
}
