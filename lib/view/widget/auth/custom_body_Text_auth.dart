import 'package:flutter/material.dart';

class CustombodyTextAuth extends StatelessWidget {
  final String textbody;
  final String? text;
  const CustombodyTextAuth({super.key, required this.textbody, this.text});

  @override
  Widget build(BuildContext context) {
    return  Container(
      margin: EdgeInsets.symmetric(horizontal: 25),
      child: Text(
        "$textbody ${text} ",
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}
