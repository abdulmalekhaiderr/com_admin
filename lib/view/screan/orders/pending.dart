import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:jiffy/jiffy.dart';
import '../../../controller/orders/order_pending_controller.dart';
import '../../../core/class/handing_data_view.dart';
import '../../../core/constant/app_color.dart';
import '../../../core/constant/app_root.dart';
import '../../../data/model/orders_modul.dart';

class Pending extends StatelessWidget {
  const Pending({super.key});

  @override
  Widget build(BuildContext context) {
    // Get.put(OrdersPendingController());
    return  Container(
        padding: EdgeInsets.all(10),
        child: GetBuilder<OrdersPendingController>(
          builder: (controller) => HandingDataView(
            statusResquest: controller.statusRequest,
            widget: ListView.builder(
              itemCount: controller.data.length,
              itemBuilder: (BuildContext context, int index) =>
                  OrdercardList(orderModul: controller.data[index]),
            ),
          ),
        ),
    );
  }
}

class OrdercardList extends GetView<OrdersPendingController> {
  final OrderModul orderModul;
  const OrdercardList({super.key, required this.orderModul});
  @override
  Widget build(BuildContext context) {
    OrdersPendingController controller = Get.put(OrdersPendingController());
    return Card(
      child: Container(
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  "number order # ${orderModul.orderId}",
                  style: TextStyle(fontSize: 18, color: AppColor.secaundColor),
                ),
                Spacer(),
                Text(
                  Jiffy.parse(orderModul.orderDatatime!).fromNow(),
                  style: TextStyle(
                    fontSize: 18,
                    color: AppColor.secaundColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Divider(),
            // Text(
            //   "order  delivery : ${controller.printOrderDelivery(orderModul.orderType)}",
            // ),
            // Text(
            //   "order  status :${controller.printOrderstatus(orderModul.orderStatus)} ",
            // ),
            Text(
              "order  payment  : ${controller.printOrderPayment(orderModul.orderPayment)}",
            ),
            Text("order  price delivery :${orderModul.orderPricedelivery} "),
            Text("  price delivery :${orderModul.orderPrice} "),
            Divider(),
            Row(
              children: [
                Text(
                  " order total :${orderModul.orderTotalprice!.toInt()} ",
                  style: TextStyle(fontSize: 18, color: AppColor.secaundColor),
                ),
                Spacer(),
                if (orderModul.orderStatus == 0)
                  MaterialButton(
                    color: AppColor.secaundColor2,
                    onPressed: () {

                      controller.getApprove1(  orderModul.orderId, orderModul.orderUsersid, );
                    },
                    child: Text("approve"),
                  ),
                SizedBox(width: 10),
                MaterialButton(
                  color: AppColor.secaundColor2,
                  onPressed: () {
                    Get.toNamed(
                      AppRoot.orderDatails,
                      arguments: {"orderModul": orderModul},
                    );
                  },
                  child: Text("order"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
