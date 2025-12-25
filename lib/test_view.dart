// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'controller/test_controller.dart';
//
// class TestView extends StatelessWidget {
//   const TestView({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     Get.put(TestController());
//     return Scaffold(
//       body: GetBuilder<TestController>(
//         builder: (controll) {
//           return HandingDataView(
//             statusResquest: controll.statusRequest,
//             widget: ListView.builder(
//               itemCount: controll.data.length,
//               itemBuilder: (context, index) {
//                 return Text("${controll.data}");
//               },
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
