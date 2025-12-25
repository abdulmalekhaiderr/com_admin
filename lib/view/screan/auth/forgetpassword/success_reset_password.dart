import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constant/app_color.dart';
import '../../../widget/auth/custom_buttom_auth.dart';

class SuccessResetPassword extends StatelessWidget {
  const SuccessResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    // Get.put(SuccessPasswordControllerImp());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.black1,
        elevation: 0.0,
        centerTitle: true,
        title: Text('reset Password'.tr, style: Theme.of(context).textTheme.bodySmall),
      ),
      // body: GetBuilder<SuccessPasswordControllerImp>(
      //   builder:(controller)=>Center(
      //     child: Container(
      //       padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 40),
      //       child: ListView(
      //         children: [
      //           Icon(Icons.check_circle ,color: AppColor.primaryColor, size: 50,),
      //           CustomButtomAuth(textButtom: "30".tr, onPessed: () {
      //             // controller.goToLogin();
      //           }),
      //
      //         ],
      //       ),
      //     ),
      //   ),
      // ),
    );
  }
}
