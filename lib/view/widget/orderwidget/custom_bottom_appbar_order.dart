import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controller/orders/order_screan_controller.dart';
import '../home_screan_bottom_appbar.dart';

class CustomBottomAppbarOrder extends StatelessWidget {
  const CustomBottomAppbarOrder({super.key});
  @override
  Widget build(BuildContext context) {
    return GetBuilder<OrderScreanControllerImp>(
      builder:(controller) =>BottomAppBar(
        shape: CircularNotchedRectangle(),
        notchMargin: 10,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ...List.generate(controller.listPage.length , (index) {
              // int i=index > 2 ? index - 1 : index;
              return  Expanded(
                child: HomeScreanBottomAppbar(
                  titlAppBottom:
                      controller.bottomappbar[index]["title"],
                  iconData: controller.bottomappbar[index]["icon"],
                  onPressedBottomApp: () {
                    controller.changePage(index);
                  },
                  active2: controller.currentpage == index ? true : false,
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

