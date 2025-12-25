
import 'package:com_admin/root.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'binding/binding.dart';
import 'core/localization/changlacol.dart';
import 'core/localization/translation.dart';
import 'core/servicers/serivces.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await inittialSerivce();
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    ChangLacolController controller =Get.put(ChangLacolController());
    return GetMaterialApp(
      locale:controller.languag,
      translations: MyTranslation(),
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo 2334',
      theme:controller.appTheme,
      initialBinding: MyBinding(),
      getPages: rootes,
    );
  }
}