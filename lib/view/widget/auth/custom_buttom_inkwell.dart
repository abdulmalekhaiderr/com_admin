
import 'package:flutter/material.dart';

import '../../../core/constant/app_color.dart';

class CustomButtomInkwellLoginOrSign extends StatelessWidget {
  final String text;
  final Function()? onTap;
  const CustomButtomInkwellLoginOrSign({super.key, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return    InkWell(
      onTap:onTap,

      child: Text( text,style: TextStyle(color: AppColor.primaryColor),),
    );
  }
}
