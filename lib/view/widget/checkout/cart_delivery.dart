import 'package:flutter/material.dart';

import '../../../core/constant/app_color.dart';

class CartDelivery extends StatelessWidget {
  final String image;
  final String title;

  final bool isctive;

  const CartDelivery({super.key, required this.image, required this.isctive, required this.title});

  @override
  Widget build(BuildContext context) {
    return     Container(

      decoration: BoxDecoration(
        color: isctive?AppColor.secaundColor:null,
        border: BoxBorder.all(color: Colors.redAccent),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(image, height: 80),

          Container(child: Text(title,
              style: TextStyle(color: isctive?Colors.white:AppColor.secaundColor),
          )
          )
        ],
      ),
    );
  }
}
