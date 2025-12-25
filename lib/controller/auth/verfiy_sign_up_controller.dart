import 'package:get/get.dart';

import '../../core/class/StatusResquest.dart';

abstract class VerfiyCodeSignUpController extends GetxController {
  goToCheckReset();
  goToVerfiyCodeSign(String verfity);
}

class VerfiyCodeSignUpControllerImp extends VerfiyCodeSignUpController {
  // late String validation;
  // late String verfityCode;
  String? email;

  StatusResquest statusResquest =StatusResquest.non;
  // VerfitycodeSignupData verfitycodeSignupData = VerfitycodeSignupData(
  //   Get.find(),
  // );

  @override
  goToCheckReset() {}

  @override
  goToVerfiyCodeSign(verfity) async {
    statusResquest = StatusResquest.loading;
    update();
    // var respons = await verfitycodeSignupData.postData(email!, verfity);
    // statusResquest = handlingData(respons);
    if (StatusResquest.success == statusResquest) {
      // if (respons["status"] == "success") {
      //   // data.addAll(respons["data"] );
      //   Get.offNamed(AppRoot.successSignUp);
      // }
      // else {
      //   Get.defaultDialog(
      //     title: "warring",
      //     middleText: " verfity code not find  ",
      //   );
      //   statusResquest = StatusResquest.failure;
      // }
      update();
    }
  }

  @override
  void onInit() {
    email = Get.arguments["email"];
    print("=====================");
    super.onInit();
  }

  resendcode(){
    // verfitycodeSignupData.resendData(email!);
  }
}
