// import 'package:e_commercer_shopping/controller/auth/sign_up_controller.dart';
// import 'package:e_commercer_shopping/core/class/handing_data_view.dart';
// import 'package:e_commercer_shopping/core/constant/app_color.dart';
// import 'package:e_commercer_shopping/view/widget/auth/custom_buttom_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
// class SuccessSignUp extends StatelessWidget {
//   const SuccessSignUp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     SignUpControllerImp controllerImp = SignUpControllerImp();
//     return Scaffold(
//       body:
//      HandingDataResq(
//        statusResquest: controllerImp.statusResquest,
//        widget:  Center(
//        child: Container(
//          child: Column(
//            children: [
//              Text(
//                "Success ",
//                style: Theme.of(context).textTheme.headlineSmall,
//              ),
//              Icon(Icons.check_circle, size: 200, color: AppColor.primaryColor),
//              Spacer(),
//              Container(
//                width: double.infinity,
//                margin: EdgeInsets.only(bottom: 15 ,right: 15 ,left: 15),
//                child: CustomButtomAuth(
//                  textButtom: "15".tr,
//                  onPessed: () {
//                    controllerImp.goToLogin();
//                  },
//                ),
//              ),
//            ],
//          ),
//        ),
//      ),
//      )
//     );
//   }
// }
