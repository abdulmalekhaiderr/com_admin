
import 'package:com_admin/core/class/StatusResquest.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../constant/image_asset.dart';

class HandingDataView extends StatelessWidget {
  final StatusResquest statusResquest;
  final Widget widget;
  const HandingDataView({super.key, required this.statusResquest, required this.widget});

  @override
  Widget build(BuildContext context) {
    return statusResquest == StatusResquest.loading ?
    Center(child: Lottie.asset(AppImageAsset1.ecommerce))
        :statusResquest == StatusResquest.offlinefailure?
     Center(child: Lottie.asset(AppImageAsset1.offline)):
    statusResquest == StatusResquest.serverfailure?
     Center(child: Lottie.asset(AppImageAsset1.serverr)):
    statusResquest == StatusResquest.failure?
     Center(child: Lottie.asset(AppImageAsset1.onData)):widget ;
  }
}

class HandingDataResq extends StatelessWidget {
  final StatusResquest statusResquest;
  final Widget widget;
  const HandingDataResq({super.key, required this.statusResquest, required this.widget});

  @override
  Widget build(BuildContext context) {
    return statusResquest == StatusResquest.loading ?
    Center(child:Text("loading...123."),
    // Lottie.asset(AppImageAsset1.ecommerce),
    )
        :statusResquest == StatusResquest.offlinefailure?
    Center(child: Lottie.asset(AppImageAsset1.offline)):
    statusResquest == StatusResquest.serverfailure?
    Center(child: Lottie.asset(AppImageAsset1.serverr)):widget ;
  }
}

