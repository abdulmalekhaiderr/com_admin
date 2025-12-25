// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:e_commercer_shopping/controller/favorite_controller.dart';
// import 'package:e_commercer_shopping/controller/items_controller.dart';
// import 'package:e_commercer_shopping/core/constant/image_asset.dart';
// import 'package:e_commercer_shopping/data/model/items_model.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import '../../../core/constant/app_color.dart';
// import '../../../core/functions/translation_data_base.dart';
// import '../../../link_api.dart';
//
// class CustomListItems extends GetView<ItemsControllerImp> {
//   final ItemsModel itemsModel;
//
//   const CustomListItems({super.key, required this.itemsModel});
//
//   @override
//   Widget build(BuildContext context) {
//     // FavoriteController controllerFav= Get.put(FavoriteController());
//     return InkWell(
//       onTap: () {
//         controller.gotoProductDatail(itemsModel);
//       },
//       child: Card(
//         child: Stack(
//           children: [
//             Padding(
//               padding: const EdgeInsets.all(10),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Hero(
//                     tag: "${itemsModel.itemId}",
//                     child: CachedNetworkImage(
//                       imageUrl:
//                           AppLink.imageitems + "/" + itemsModel.itemImage!,
//                       height: 100,
//                       fit: BoxFit.fill,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Text(
//                     translationDataBase(
//                       itemsModel.itemNameAr,
//                       itemsModel.itemName,
//                     ),
//                     style: const TextStyle(
//                       color: AppColor.black1,
//                       fontSize: 16,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Row(
//
//                     children: [
//                       Container(
//                         alignment: Alignment.bottomCenter,
//                         height: 22,
//                      child: Icon(Icons.timer_sharp),
//                       ),
//                       Text("${controller.deliverytime} Mintue ", textAlign: TextAlign.center ,style: TextStyle(fontFamily: 'sans'),),
//                     ],
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         "${itemsModel.itemPriceDiscount!.toInt()} \$",
//                         style: const TextStyle(
//                           color: AppColor.primaryColor,
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           fontFamily: "sans",
//                         ),
//                       ),
//                       GetBuilder<FavoriteController>(
//                         builder: (controller) => IconButton(
//                           onPressed: () {
//                             if (controller.isFavorite[itemsModel.itemId] ==
//                                 "1") {
//                               controller.setFavorite(itemsModel.itemId, "0");
//                               controller.removeFavorite(itemsModel.itemId!);
//                             } else {
//                               controller.setFavorite(itemsModel.itemId, "1");
//                               controller.addFavorite(itemsModel.itemId!);
//                             }
//                           },
//                           icon: Icon(
//                             controller.isFavorite[itemsModel.itemId] == "1"
//                                 ? Icons.favorite
//                                 : Icons.favorite_border_outlined,
//                             color: AppColor.primaryColor,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             if (itemsModel.itemDescount != 0)
//               Positioned(
//                 top: 4,
//                 left: 4,
//                 child: Image.asset(AppImageAsset1.saledicount, height: 40),
//               ),
//           ],
//         ),
//       ),
//     );
//     //   InkWell(
//     //   onTap: () {
//     //     controller.gotoProductDatail(itemsModel);
//     //   },
//     //   child: Padding(
//     //     padding: EdgeInsets.all(5),
//     //     child: Card(
//     //       child: Column(
//     //         mainAxisAlignment: MainAxisAlignment.center,
//     //         crossAxisAlignment: CrossAxisAlignment.center,
//     //         children: [
//     //           Hero(
//     //             tag: "${itemsModel.itemId}",
//     //             //cachnetwork
//     //             child: Image.asset('assets/images/lapot.jpeg'),
//     //           ),
//     //           Text(
//     //             " ${translationDataBase(itemsModel.itemNameAr, itemsModel.itemName)} ",
//     //             style: TextStyle(fontSize: 14, fontWeight:
//     //             FontWeight.bold),
//     //           ),
//     //           Text(
//     //             " ${translationDataBase(itemsModel.itemDescAr, itemsModel.itemDesc)} ",
//     //             overflow: TextOverflow.ellipsis,
//     //             style: TextStyle(
//     //               color: AppColor.grey2,
//     //               fontWeight: FontWeight.bold,
//     //             ),
//     //             textAlign: TextAlign.start,
//     //           ),
//     //           Row(
//     //             mainAxisAlignment: MainAxisAlignment.spaceAround,
//     //
//     //             children: [
//     //               Container(child: Text("ratning ")),
//     //               Row(
//     //                 children: [
//     //                   ...List.generate(
//     //                     5,
//     //                     (index) =>
//     //                         Icon(size: 10, Icons.star, color: Colors.amber),
//     //                   ),
//     //                 ],
//     //               ),
//     //             ],
//     //           ),
//     //
//     //           Row(
//     //             mainAxisAlignment: MainAxisAlignment.spaceAround,
//     //             children: [
//     //               Text(
//     //                 "${itemsModel.itemPrice!} \$",
//     //                 style: TextStyle(
//     //                   color: AppColor.primaryColor,
//     //                   fontFamily: 'sans',
//     //                   fontSize: 16,
//     //                   fontWeight: FontWeight.bold,
//     //                 ),
//     //               ),
//     //
//     //               GetBuilder<FavoriteController>(
//     //                   builder: (controller) => IconButton(
//     //                       onPressed: () {
//     //
//     //                         if (controller.isFavorite[itemsModel.itemId] =="1") {
//     //                           controller.setFavorite(
//     //                               itemsModel.itemId, "0");
//     //
//     //                           print("===========itemsModel.itemId if in=========");
//     //                           print(controller.isFavorite[itemsModel.itemId]);
//     //                           controller
//     //                               .removeFavorite(itemsModel.itemId!);
//     //                         } else {
//     //                           controller.setFavorite(
//     //                               itemsModel.itemId, "1");
//     //                           print("===========itemsModel.itemId else in=========");
//     //                           print(controller.isFavorite[itemsModel.itemId]);
//     //                           controller.addFavorite(itemsModel.itemId!);
//     //                         }
//     //
//     //                         print("controller.isFavorite[itemsModel.itemId]??????");
//     //                         print(controller.isFavorite[itemsModel.itemId] );
//     //                       },
//     //                       icon: Icon(
//     //                         controller.isFavorite[itemsModel.itemId] ==  "1"
//     //                             ? Icons.favorite
//     //                             : Icons.favorite_border_outlined,
//     //                         color: AppColor.primaryColor,
//     //                       )
//     //                   )
//     //               )
//     //
//     //
//     //             ],
//     //           ),
//     //         ],
//     //       ),
//     //     ),
//     //   ),
//     // );
//   }
// }
