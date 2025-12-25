import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controller/auth/login_controller.dart';
import '../../../core/class/handing_data_view.dart';
import '../../../core/constant/app_color.dart';
import '../../../core/functions/alert_app_exit.dart';
import '../../../core/functions/validinput.dart';
import '../../../core/shared/custom_text_Form_field_auth.dart';
import '../../widget/auth/custom_body_Text_auth.dart';
import '../../widget/auth/custom_buttom_auth.dart';
import '../../widget/auth/custom_buttom_inkwell.dart';
import '../../widget/auth/custom_title_text_auth.dart';
import '../../widget/auth/logo_auth.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    LoginControllerImp controller1 = Get.put(LoginControllerImp());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.black1,
        elevation: 0.0,
        centerTitle: true,
        title: Text('26'.tr, style: Theme.of(context).textTheme.bodySmall),
      ),
      body: WillPopScope(
        onWillPop: alertExitApp,
        child:
        GetBuilder<LoginControllerImp>(builder: (controller)
        =>HandingDataResq(statusResquest: controller.statusResquest,
          widget: Container(
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 40),
          child: Form(
            key: controller1.globalKey,
            child: ListView(
              children: [
                LogoAuth(),
                Customtitletext(titletext: '10'.tr),
                SizedBox(height: 20),
                CustombodyTextAuth(textbody: '11'.tr),
                SizedBox(height: 25),
                CustomTextFormFieldAuth(
                  isnumber: false,
                  validator: (val) {
                    return validInput(val: val, min: 5, max: 100, type: "email");
                  },
                  controller: controller1.email,
                  hintText: '12'.tr,
                  labletext: "18".tr,
                  iconData: Icons.email_outlined,
                ), CustomTextFormFieldAuth(
                  obscureText: controller.isShowpassowrd,
                  onTapIcon: (){
                    controller.showPassowrd();
                  },
                  isnumber: false,
                  validator: (val) {
                    return validInput(
                      val: val!,
                      min: 10,
                      max: 30,
                      type: "password",
                    );
                  },
                  controller: controller1.password,
                  hintText: '13'.tr,
                  labletext: "19".tr,
                  iconData: Icons.lock_outlined,
                ),

                InkWell(
                  onTap: () {
                    controller1.goToForgetPassword();
                  },
                  child: Text("14".tr, textAlign: TextAlign.start),
                ),
                CustomButtomAuth(
                  textButtom: "15".tr,
                  onPessed: () {
                    controller1.pageHome();
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("16".tr),
                    CustomButtomInkwellLoginOrSign(
                      onTap: () {
                        controller1.pageSignUp();
                      },
                      text: "17".tr,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        )
        ),
      ),
    );
  }
}


