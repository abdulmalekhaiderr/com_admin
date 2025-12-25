import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/orders/order_accept_controller.dart';
import '../../../core/class/handing_data_view.dart';
import '../../widget/orderwidget/order_accepte_list.dart';


class OrderAccept extends StatelessWidget {
  const OrderAccept({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(OrderAcceptController());
    return  Container(
        padding: EdgeInsets.all(10),
        child: GetBuilder<OrderAcceptController>(
          builder: (controller) => HandingDataView(
            statusResquest: controller.statusRequest,
            widget: ListView.builder(
              itemCount: controller.data.length,
              itemBuilder: (BuildContext context, int index) =>
                  OrderAcceptList(orderModul: controller.data[index]),
            ),
          ),
        ),

    );
  }
}
