import 'package:com_admin/core/constant/app_root.dart';
import 'package:com_admin/core/constant/image_asset.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../controller/home_cotroller.dart';
import '../widget/pagehome/custom_cart_home.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    HomeControllerImp controllerImp = Get.put(HomeControllerImp());

    return Scaffold(
      appBar: AppBar(
        title: Text("home"),
      ),
      body: GetBuilder<HomeControllerImp>(
        builder: (controller) => Container(
            margin: EdgeInsets.symmetric(horizontal: 15, vertical: 15),
            child: ListView(
              children: [
                GridView(

                  physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: getValueForScreenType<int>(
                          context: context,
                          mobile: 3,
                          tablet: 4,
                          // desktop: 60,
                        ),
                        mainAxisExtent: 150
                    ),
                children: [
                  CustomCartHome(text: 'home', imagecategories:"${AppImageAsset1.imagesw}", onClick: () {
                    Get.toNamed(AppRoot.Categoriesview);
                  }),
                  CustomCartHome(text: 'notifitions', imagecategories:"${AppImageAsset1.notification}", onClick: () {

                  }),
                  CustomCartHome(text: 'message', imagecategories:"${AppImageAsset1.massege}", onClick: () {}),
                  CustomCartHome(text: 'order', imagecategories:"${AppImageAsset1.order}", onClick: () {

                    Get.toNamed(AppRoot.orderhome);
                  }),
                  CustomCartHome(text: 'report', imagecategories:"${AppImageAsset1.report}", onClick: () {}),
                  CustomCartHome(text: 'item', imagecategories:"${AppImageAsset1.items}", onClick: () {

                    Get.toNamed(AppRoot.itemview);
                  }),


                ],)
              ],
            ),
          ),
        ),
    );
  }
}

// class ListItemsSearch extends GetView<HomeControllerImp> {
//   final List<ItemsModel> listDataModul;
//   const ListItemsSearch({super.key, required this.listDataModul});
//
//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       shrinkWrap: true,
//         physics: NeverScrollableScrollPhysics(),
//         itemCount: listDataModul.length,
//         itemBuilder: (context ,index){
//
//       return InkWell(
//         onTap: (){
//           // controller.gotoProductDatail(listDataModul[index]);
//
//         },
//         child: ListView.builder(
//           shrinkWrap: true,
//             physics: NeverScrollableScrollPhysics(),
//             itemCount: listDataModul.length,
//             itemBuilder: (context,index )=>Card(
//               child: Row(
//                 children: [
//                   Expanded(child: CachedNetworkImage(imageUrl: "${AppLink.imageitems}/${listDataModul[index].itemImage}"))
//                 ,Expanded(
//                       flex: 2,
//                       child: ListTile(
//                   subtitle: Text("${listDataModul[index].itemPrice}"),
//                   title: Text('${listDataModul[index].itemName}'),))
//                 ],
//               ),
//             )),
//       );
//     });
//   }
// }
