import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../controller/foregetpassword/check_email_controller.dart';
import '../../../../core/class/handing_data_view.dart';
import '../../../../core/constant/app_color.dart';
import '../../../../core/functions/validinput.dart';
import '../../../../core/shared/custom_text_Form_field_auth.dart';
import '../../../widget/auth/custom_body_Text_auth.dart';
import '../../../widget/auth/custom_buttom_auth.dart';
import '../../../widget/auth/custom_title_text_auth.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(CheckEmailControllerImp());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColor.black1,
        elevation: 0.0,
        centerTitle: true,
        title: Text('14'.tr, style: Theme.of(context).textTheme.bodySmall),
      ),
      body: GetBuilder<CheckEmailControllerImp>(
        builder: (controller) =>
             HandingDataResq(
               statusResquest: controller.statusResquest,
               widget: Form(
                  key: controller.globalKey,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 40,
                    ),
                    child: ListView(
                      children: [
                        Customtitletext(titletext: '14'.tr),
                        SizedBox(height: 20),
                        CustombodyTextAuth(textbody: '11'.tr),
                        SizedBox(height: 25),
                        CustomTextFormFieldAuth(
                          isnumber: false,
                          validator: (val) {
                            return validInput(
                              val: val,
                              min: 5,
                              max: 100,
                              type: "email",
                            );
                          },
                          controller: controller.email,
                          hintText: '12'.tr,
                          labletext: "18".tr,
                          iconData: Icons.email_outlined,
                        ),
                        CustomButtomAuth(
                          textButtom: "30".tr,
                          onPessed: () {
                            controller.pageHome();
                          },
                        ),
                      ],
                    ),
                  ),
                ),
             ),
      ),
    );
  }
}
