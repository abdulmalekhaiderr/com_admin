import 'package:flutter/material.dart';

import '../../../core/constant/app_color.dart';

class Customtitle extends StatelessWidget {
  final String title;
  const Customtitle( {super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: TextStyle(fontSize: 20, color: AppColor.secaundColor),
      ),
    );
  }
}
