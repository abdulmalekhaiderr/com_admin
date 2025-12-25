import 'package:flutter/material.dart';

import '../../../core/constant/app_color.dart';

class CartAddressType extends StatelessWidget {
  final String title;
  final String body;
  final bool isctive;
  const CartAddressType({super.key, required this.title, required this.body, required this.isctive});

  @override
  Widget build(BuildContext context) {
    return    Card(
      color: isctive? AppColor.secaundColor:null,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListTile(
        title: Text(
          title,
          style: TextStyle(
            color:isctive? Colors.white:null,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        subtitle: Text(
         body,
          style: TextStyle(
            color:isctive? Colors.white:null,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
