import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../firebase_options.dart';



class MySerivces extends GetxService {
  late SharedPreferences sharedPreferences;

  Future<MySerivces> init() async {
    await  Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    sharedPreferences = await SharedPreferences.getInstance();
    return this;
  }
}

inittialSerivce() async {
  await Get.putAsync(() => MySerivces().init());
}
