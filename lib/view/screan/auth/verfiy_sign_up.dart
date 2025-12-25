// import 'package:e_commercer_shopping/controller/auth/verfiy_code_controller.dart';
// import 'package:e_commercer_shopping/controller/auth/verfiy_sign_up_controller.dart';
// import 'package:e_commercer_shopping/core/class/StatusResquest.dart';
// import 'package:e_commercer_shopping/core/class/handing_data_view.dart';
// import 'package:e_commercer_shopping/core/constant/app_color.dart';
// import 'package:e_commercer_shopping/view/widget/auth/custom_body_Text_auth.dart';
// import 'package:e_commercer_shopping/view/widget/auth/custom_title_text_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
// import 'package:get/get.dart';
//
// class VerfitySignUP extends StatelessWidget {
//   const VerfitySignUP({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//      Get.put(VerfiyCodeSignUpControllerImp());
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: AppColor.black1,
//         elevation: 0.0,
//         centerTitle: true,
//         title: Text('verfiy code'.tr, style: Theme.of(context).textTheme.bodySmall),
//       ),
//       body:
//       GetBuilder<VerfiyCodeSignUpControllerImp>(builder: (controller)=>
//
//       HandingDataResq(
//         statusResquest: controller.statusResquest,
//         widget: Container(
//           // padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 40),
//           child: ListView(
//             children: [
//               Customtitletext(titletext: ' code'),
//               SizedBox(height: 20),
//               CustombodyTextAuth(textbody: '29'.tr ,text: "${controller.email}",),
//               SizedBox(height: 25),
//               OtpTextField(
//                 fieldWidth: 40,
//                 numberOfFields: 5,
//                 borderColor: Color(0xFF512DA8),
//                 //set to true to show as box or false to show as dash
//                 showFieldAsBox: true,
//                 //runs when a code is typed in
//                 onCodeChanged: (String code) {
//                   //handle validation or checks here
//                 },
//                 //runs when every textfield is filled
//                 onSubmit: (String verificationCode){
//                   controller.goToVerfiyCodeSign(verificationCode );
//                   showDialog(
//                       context: context,
//                       builder: (context){
//                         return AlertDialog(
//                           title: Text("Verification Code"),
//                           content: Text('Code entered is $verificationCode'),
//                         );
//                       }
//                   );
//                 }, // end onSubmit
//               ),
//
//               InkWell(
//                 onTap: (){
//                   controller.resendcode();
//                 },child: Text("resend code "),
//               )
//             ],
//           ),
//         ),
//       ),
//       )
//     );
//   }
// }
