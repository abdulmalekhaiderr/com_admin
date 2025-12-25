import 'package:get/get.dart';

import '../../core/constant/app_root.dart';

abstract class VerfiyCodeController extends GetxController {
  goToCheckReset();
  goToResetPassword();
}

class VerfiyCodeControllerImp extends VerfiyCodeController{
  late String validation;
  @override
  goToCheckReset() {
  }

  @override
  goToResetPassword() {
    Get.offAllNamed(AppRoot.resetPassword);

  }
  @override
  void onInit() {
    super.onInit();
  }



}
