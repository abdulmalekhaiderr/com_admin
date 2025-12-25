import 'package:flutter/material.dart';

import '../../../core/constant/app_color.dart';

class CustomButtonLanguag extends StatelessWidget {
  final String textLanguag;
  final  Function()? onPressed;

  const CustomButtonLanguag({super.key, required this.textLanguag, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return             Container(
        alignment: Alignment.center,

        child: MaterialButton(
          padding: EdgeInsets.symmetric(horizontal: 80),
          color: AppColor.primaryColor,
          onPressed: onPressed,
          child: Text(textLanguag ,
          style: TextStyle(color: Colors.white ,
              fontWeight: FontWeight.bold), ),))
    ;
  }
}
