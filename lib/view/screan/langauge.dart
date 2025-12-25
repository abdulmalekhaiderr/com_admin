import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../core/constant/app_root.dart';
import '../../core/localization/changlacol.dart';
import '../widget/language/custom_button_languag.dart';

class Language extends GetView<ChangLacolController> {
  const Language({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("1".tr ,style: Theme.of(context).textTheme.headlineSmall,),
            SizedBox(height: 10,),
            CustomButtonLanguag(textLanguag: "Ar" ,onPressed: (){
              controller.changeLocal('ar');
              Get.toNamed(AppRoot.login);
            },),
            CustomButtonLanguag(textLanguag: "En" ,
              onPressed: (){
                controller.changeLocal('en');
                Get.toNamed(AppRoot.login);

              },),
          ],
        ),
        
      ),
    );
  }
}
