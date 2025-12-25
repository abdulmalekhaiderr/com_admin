import 'package:flutter/material.dart';

import '../../../core/constant/app_color.dart';
import '../../../core/constant/image_asset.dart';

class LogoAuth extends StatelessWidget {
  const LogoAuth({super.key});

  @override
  Widget build(BuildContext context) {
    return
      Container(

        padding: EdgeInsets.all(4),
        alignment: Alignment.center,
        decoration: BoxDecoration(

            borderRadius: BorderRadius.circular(100),
            // color: AppColor.grey2
        ),
        child: CircleAvatar(
          radius: 40,
          backgroundColor: AppColor.grey,
          backgroundImage: AssetImage(AppImageAsset1.logo),
        ),
      );

  }
}
