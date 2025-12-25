
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../view/screan/orders/archive.dart';
import '../../view/screan/orders/order_accepte.dart';
import '../../view/screan/orders/pending.dart';



abstract class OrderScreanController extends GetxController {
  changePage(int currentpage);
}
class OrderScreanControllerImp extends OrderScreanController {
  int currentpage = 0;


List<Widget> listPage = [
    Pending(),

   OrderAccept(),
   OrdersArchive(),
  //  OffersView(),
  // Setting()
  ];

  List  bottomappbar = [
    {"title":"pending",
      "icon": Icons.padding
    }

    , {"title": "accept",
      "icon": Icons.person_2_outlined
    },{"title": "archive",
      "icon": Icons.person_2_outlined
    }
  ] ;

  @override
  changePage(int i) {
    currentpage = i;
    update();
  }
}




// abstract class HomeScreanController  extends GetxController{
//   changPage(int currunt);
// }
// class HomeScreanControllerImp extends HomeScreanController{

//   int curruntPage=0;
//   List<Widget> list=[
//     HomeScrean(),
//     Column(
//       children: [
//         Center(child: Text("setting"),),
//       ],
//     ),
//     Column(
//       children: [
//         Center(child: Text("favort"),),
//       ],
//     ),
//     Column(
//       children: [
//         Center(child: Text("fjskd"),),
//       ],
//     ),
//   ];



//   @override
//   changPage( currunt) {
//     curruntPage=currunt;
//     // list[curruntPage];
//     update();
//   }
//   @override
//   void onInit() {

//     super.onInit();
//   }
// }