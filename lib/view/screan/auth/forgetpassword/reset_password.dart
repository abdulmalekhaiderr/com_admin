import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constant/app_color.dart';
import '../../../../core/functions/validinput.dart';
import '../../../../core/shared/custom_text_Form_field_auth.dart';
import '../../../widget/auth/custom_body_Text_auth.dart';
import '../../../widget/auth/custom_buttom_auth.dart';
import '../../../widget/auth/custom_title_text_auth.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    // Get.put(ResetPasswordControllerImp());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.black1,
        elevation: 0.0,
        centerTitle: true,
        title: Text('reset Password'.tr, style: Theme.of(context).textTheme.bodySmall),
      ),
      // body: GetBuilder<ResetPasswordControllerImp>(
      //   builder:(controller)=>HandingDataResq(statusResquest: controller.statusResquest, widget:  Form(
      //       key: controller.globalKey,
      //       child: ListView(
      //         children: [
      //           Customtitletext(titletext: '35'.tr),
      //           SizedBox(height: 20),
      //           CustombodyTextAuth(textbody: '34'.tr),
      //           SizedBox(height: 25),
      //           CustomTextFormFieldAuth(
      //             obscureText: controller.isShowpassowrd,
      //             onTapIcon: (){
      //               controller.showPassowrd();
      //             },
      //             validator: (val){
      //               return validInput(
      //                 val: val!,
      //                 min: 10,
      //                 max: 30,
      //                 type: "password",
      //               );
      //             },
      //             isnumber: false,
      //             controller: controller.password,
      //             hintText: '13'.tr,
      //             labletext: "19".tr,
      //             iconData: Icons.lock_outlined,
      //           ),
      //           CustomTextFormFieldAuth(
      //             isnumber: false,
      //             obscureText: controller.isShowpassowrd,
      //             onTapIcon: (){
      //               controller.showPassowrd();
      //             },
      //             validator: (val){
      //               return validInput(
      //                 val: val!,
      //                 min: 10,
      //                 max: 30,
      //                 type: "password",
      //               );
      //             },
      //
      //             controller: controller.repassword,
      //             hintText: '13'.tr,
      //             labletext: "19".tr,
      //             iconData: Icons.lock_outlined,
      //           ),
      //           CustomButtomAuth(textButtom: "30".tr, onPessed: () {
      //             controller.pageHome();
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
