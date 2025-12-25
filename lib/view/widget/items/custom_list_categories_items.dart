// import 'package:e_commercer_shopping/controller/home_cotroller.dart';
// import 'package:e_commercer_shopping/controller/items_controller.dart';
// import 'package:e_commercer_shopping/core/constant/app_color.dart';
// import 'package:e_commercer_shopping/core/functions/translation_data_base.dart';
// import 'package:e_commercer_shopping/data/model/Categories_model.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
//
// class CustomListCategoriesItems extends GetView<HomeControllerImp> {
//   const CustomListCategoriesItems({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
//       margin: EdgeInsets.symmetric(vertical: 5),
//      constraints: BoxConstraints(minHeight: 30, maxHeight: 50),
//       child: ListView.separated(
//         separatorBuilder: (context, index) =>
//             SizedBox(width: 10),
//         itemCount: controller.categories.length,
//         scrollDirection: Axis.horizontal,
//         itemBuilder: (context, index) {
//
//           return Categories(
//             i:  index,
//             categoriesModel: CategoriesModel.fromJson(
//               controller.categories[index],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
//
// class Categories extends GetView<ItemsControllerImp> {
//   final CategoriesModel categoriesModel;
//   final int? i;
//   const Categories(  {super.key, required this.categoriesModel,required this.i,});
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () {
//         controller.changCat(i! ,categoriesModel.categoriesId!);
//       },
//       child: GetBuilder<ItemsControllerImp>(
//         builder:(controller)=> Container(
//           padding: EdgeInsets.all(10),
//           decoration:controller.selectedcat==i? BoxDecoration(
//            border:  BoxBorder.fromLTRB(bottom: BorderSide(width: 3,color: AppColor.primaryColor))
//           ):null,
//           child:
//               Column(
//                 children: [
//                   Text("${translationDataBase(categoriesModel.categoriesNameAr, categoriesModel.categoriesName)}"),
//                 ],
//               ),
//
//         ),
//       ),
//     );
//   }
// }
