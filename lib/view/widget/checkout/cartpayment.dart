
import 'package:flutter/material.dart';

import '../../../core/constant/app_color.dart';

class CartPayment extends StatelessWidget {
  final String title;
  final bool isctive;
  const CartPayment({super.key, required this.title, required this.isctive});

  @override
  Widget build(BuildContext context) {
    return  Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      margin: EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: isctive ==true ? AppColor.secaundColor:AppColor.grey,
        borderRadius: BorderRadius.circular(10),
      ),

      child: Text(
        title,
        style: TextStyle(
          color: isctive ?Colors.white:null,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
