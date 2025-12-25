import 'package:cached_network_image/cached_network_image.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controller/home_cotroller.dart';
import '../../../core/constant/app_color.dart';
import '../../../core/functions/translation_data_base.dart';

class CustomItems extends GetView<HomeControllerImp> {
  const CustomItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      // child: ListView.builder(
      //     scrollDirection: Axis.horizontal,
      //     itemCount: controller.items.length,
      //     itemBuilder: (context, index) =>Text("data")
      //         // Items(itemsModel: ItemsModel.fromJson(controller.items[index]))
      // ),
    ) ;
  }
}



// class Items extends GetView<HomeControllerImp> {
//   final ItemsModel itemsModel;
//   const Items({super.key, required this.itemsModel});
//
//   @override
//   Widget build(BuildContext context) {
//     return  InkWell(
//       onTap: (){
//         controller.gotoProductDatail(itemsModel);
//       },
//       child: Stack(
//           children: [
//             Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               padding: EdgeInsets.symmetric(horizontal: 5),
//               height: 100,
//               width: 120,
//               child: CachedNetworkImage(
//                 imageUrl:
//                 AppLink.imageitems + "/" + itemsModel.itemImage!,
//                 height: 100,
//                 fit: BoxFit.fill,
//               ),
//             ),
//             Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(20),
//                 color: AppColor.black1.withOpacity(0.3),
//               ),
//               width: 115,
//               height: 100,
//             ),
//             Container(
//               padding: EdgeInsets.only(left: 10),
//               child: Text(
//                 "${translationDataBase(itemsModel.itemNameAr, itemsModel.itemName)}",
//               ),
//             ),
//           ],
//
//       ),
//     );
//   }
// }
