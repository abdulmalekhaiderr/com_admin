import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/orders/orders_archive_controller.dart';
import '../../../core/class/handing_data_view.dart';
import '../../widget/orderwidget/order_archive_list.dart';

class OrdersArchive extends StatelessWidget {
  const OrdersArchive({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OrdersArchiveController());
    return  Container(
        padding: EdgeInsets.all(10),
        child: GetBuilder<OrdersArchiveController>(
            builder: (controller) => HandingDataView(statusResquest: controller.statusRequest, widget: ListView.builder(
              itemCount: controller.data.length,
              itemBuilder: (BuildContext context, int index) =>
                  OrdersArchiveList(orderModul: controller.data[index]),
            ),)
        ),
      );
  }
}


