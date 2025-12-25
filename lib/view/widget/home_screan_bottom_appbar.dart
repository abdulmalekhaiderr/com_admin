import 'package:flutter/material.dart';

import '../../core/constant/app_color.dart';

class HomeScreanBottomAppbar extends StatelessWidget {
  final String titlAppBottom;
  final IconData iconData;
  final void Function() onPressedBottomApp;
  final bool active2;

  const HomeScreanBottomAppbar({
    super.key,
    required this.titlAppBottom,
    required this.iconData,
    required this.onPressedBottomApp,
    required this.active2,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressedBottomApp,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          Icon(
            iconData,
            color: active2 == true ? AppColor.primaryColor : AppColor.grey2,
          ),
          Text(
            titlAppBottom,
            style: TextStyle(
              color: active2 == true ? AppColor.primaryColor : AppColor.grey2,
            ),
          ),
        ],
      ),
    );
  }
}
