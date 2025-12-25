// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:e_commercer_shopping/controller/myfavorite_controller.dart';
// import 'package:e_commercer_shopping/core/functions/translation_data_base.dart';
// import 'package:e_commercer_shopping/link_api.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../core/constant/app_color.dart';
// import '../../../data/model/myfavorite_modul.dart';
//
// class CustomListFavoriteItem extends GetView<MyFavoriteController> {
//   final MyfavoriteModul itemsModel;
//
//   const CustomListFavoriteItem({super.key, required this.itemsModel});
//
//   @override
//   Widget build(BuildContext context) {
//     // FavoriteController controllerFav= Get.put(FavoriteController());
//     return InkWell(
//       onTap: () {
//         // controller.gotoProductDatail(itemsModel);
//       },
//       child: Padding(
//         padding: EdgeInsets.all(5),
//         child: GetBuilder<MyFavoriteController>(
//           builder:(controller) =>Card(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 Hero(
//                   tag: "${itemsModel.itemId}",
//                   //cachnetwork
//                   child:
//                   CachedNetworkImage(imageUrl: "${AppLink.imageitems}/${itemsModel.itemImage}" ,height: 100,fit: BoxFit.scaleDown,)
//                 ),
//                 Text(
//                   " ${translationDataBase(itemsModel.itemNameAr, itemsModel.itemName!)} ",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//                 Text(
//                   " ${translationDataBase(itemsModel.itemDescAr, itemsModel.itemDesc!)} ",
//                   overflow: TextOverflow.ellipsis,
//                   // maxLines: 2,
//                   style: TextStyle(
//                     color: AppColor.grey2,
//                     fontWeight: FontWeight.bold,
//                   ),
//                   textAlign: TextAlign.start,
//                 ),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: [
//                     Container(child: Text("ratning ")),
//                     Row(
//                       children: [
//                         ...List.generate(
//                           5,
//                           (index) =>
//                               Icon(size: 10, Icons.star, color: Colors.amber),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceAround,
//                   children: [
//                     Text(
//                       "${itemsModel.itemPrice!} \$",
//                       style: TextStyle(
//                         color: AppColor.primaryColor,
//                         fontFamily: 'sans',
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//
//                     // GetBuilder<FavoriteController>(
//                     IconButton(
//                       onPressed: () {
//                         controller.deleteFavorite(
//                           itemsModel.favoriteId,
//                         );
//                       },
//                       icon: Icon(Icons.delete, color: AppColor.primaryColor),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
