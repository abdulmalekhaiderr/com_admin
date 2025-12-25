// import 'package:e_commercer_shopping/controller/auth/sign_up_controller.dart';
// import 'package:e_commercer_shopping/core/class/handing_data_view.dart';
// import 'package:e_commercer_shopping/core/constant/app_color.dart';
// import 'package:e_commercer_shopping/core/functions/alert_app_exit.dart';
// import 'package:e_commercer_shopping/core/functions/validinput.dart';
// import 'package:e_commercer_shopping/view/widget/auth/custom_buttom_auth.dart';
// import 'package:e_commercer_shopping/view/widget/auth/custom_body_Text_auth.dart';
// import 'package:e_commercer_shopping/view/widget/auth/custom_buttom_inkwell.dart';
// import 'package:e_commercer_shopping/core/shared/custom_text_Form_field_auth.dart';
// import 'package:e_commercer_shopping/view/widget/auth/custom_title_text_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// class SignUp extends StatelessWidget {
//   const SignUp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     Get.put(SignUpControllerImp());
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: AppColor.black1,
//         elevation: 0.0,
//         centerTitle: true,
//         title: Text('26'.tr, style: Theme.of(context).textTheme.bodySmall),
//       ),
//       body: GetBuilder<SignUpControllerImp>(
//         builder: (controller) => WillPopScope(
//           onWillPop: alertExitApp,
//           child: GetBuilder<SignUpControllerImp>(
//             builder: (controller) => HandingDataResq(
//               statusResquest: controller.statusResquest,
//               widget: Form(
//                 key: controller.globalKey,
//                 child: ListView(
//                   children: [
//                     Customtitletext(titletext: '10'.tr),
//                     SizedBox(height: 20),
//                     CustombodyTextAuth(textbody: '11'.tr),
//                     SizedBox(height: 25),
//                     CustomTextFormFieldAuth(
//                       isnumber: false,
//                       validator: (val) {
//                         return validInput(
//                           val: val,
//                           min: 5,
//                           max: 13,
//                           type: "username",
//                         );
//                       },
//                       controller: controller.username,
//                       hintText: '23'.tr,
//                       labletext: "20".tr,
//                       iconData: Icons.person_2_outlined,
//                     ),
//                     CustomTextFormFieldAuth(
//                       isnumber: false,
//                       validator: (val) {
//                         return validInput(
//                           val: val,
//                           min: 5,
//                           max: 100,
//                           type: "email",
//                         );
//                       },
//                       controller: controller.email,
//                       hintText: '12'.tr,
//                       labletext: "18".tr,
//                       iconData: Icons.email_outlined,
//                     ),
//                     CustomTextFormFieldAuth(
//                       validator: (val) {
//                         return validInput(
//                           val: val!,
//                           min: 5,
//                           max: 11,
//                           type: "phone",
//                         );
//                       },
//                       isnumber: true,
//                       controller: controller.phone,
//                       hintText: '22'.tr,
//                       labletext: "21".tr,
//                       iconData: Icons.person_2_outlined,
//                     ),
//                     CustomTextFormFieldAuth(
//                       isnumber: false,
//                       validator: (val) {
//                         return validInput(
//                           val: val,
//                           min: 5,
//                           max: 30,
//                           type: "password",
//                         );
//                       },
//                       controller: controller.password,
//                       hintText: '13'.tr,
//                       labletext: "19".tr,
//                       iconData: Icons.lock_outlined,
//                     ),
//                     Text("14".tr, textAlign: TextAlign.start),
//                     CustomButtomAuth(
//                       textButtom: "15".tr,
//                       onPessed: () {
//                         controller.goToverfiyCodeSign();
//                       },
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text("25".tr),
//                         CustomButtomInkwellLoginOrSign(
//                           text: '9'.tr,
//                           onTap: () {
//                             controller.goToLogin();
//                           },
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
