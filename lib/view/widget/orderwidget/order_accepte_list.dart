import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:jiffy/jiffy.dart';
import '../../../controller/orders/order_accept_controller.dart';
import '../../../core/constant/app_color.dart';
import '../../../core/constant/app_root.dart';
import '../../../data/model/orders_modul.dart';

class OrderAcceptList extends GetView<OrderAcceptController> {
  final OrderModul orderModul;
  const OrderAcceptList({super.key, required this.orderModul});
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
                children:[
                  Text(
                    "number order # ${orderModul.orderId}",
                    style: TextStyle(fontSize: 18, color: AppColor.secaundColor),
                  ),
                  Spacer(),
                  Text(
                    Jiffy.parse(orderModul.orderDatatime!).fromNow(),
                    style: TextStyle(fontSize: 18, color: AppColor.secaundColor,fontWeight: FontWeight.bold),
                  ),
                ]
            ),
            Divider(),
            // Text("order  delivery : ${controller.printOrderDelivery(orderModul.orderType)}"),
            // Text("order  status :${controller.printOrderstatus(orderModul.orderStatus)} "),
            Text("order  payment  : ${controller.printOrderPayment(orderModul.orderPayment)}"),
            Text("order  price delivery :${orderModul.orderPricedelivery} "),
            Text("  price delivery :${orderModul.orderPrice} "),
            Divider(),
            Row(children: [
              Text(
                "order total :${orderModul.orderTotalprice!.toInt()} ",
                style: TextStyle(fontSize: 18, color: AppColor.secaundColor),
              ),
              Spacer(),
              MaterialButton(
                color: AppColor.secaundColor2,
                onPressed: (){
                  Get.toNamed(AppRoot.orderDatails,arguments: {
                    "orderModul":orderModul,
                  });
                },child: Text("datails"),),
              SizedBox(width: 10,),
             if(orderModul.orderStatus ==1) MaterialButton(
                color: AppColor.secaundColor2,
                onPressed: (){
                 controller.donePrepare(orderModul.orderId, orderModul.orderUsersid,orderModul.orderType);
                },child: Text("done"),),
              SizedBox(width: 10,),

            ],)
          ],
        ),
      ),
    );
  }
}