import 'package:flutter/material.dart';

class CustomTextFormFieldAuth extends StatelessWidget {
  final String hintText;
  final String labletext;
  final IconData iconData;
  final TextEditingController? controller;
  final String? Function(String?) validator;
  final bool isnumber;
  final bool? obscureText;
 final Function()? onTapIcon;

  const CustomTextFormFieldAuth({
    super.key,
    this.onTapIcon,
    this.obscureText,
    required this.hintText,
    required this.labletext,
    required this.iconData,
    required this.controller,
    required this.validator,
    required this.isnumber,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 30),
      child: TextFormField(
        obscureText: obscureText == null || obscureText ==false ?false:true,
        keyboardType: isnumber?TextInputType.phone:TextInputType.text,
        validator: validator,
        controller: controller,
        decoration: InputDecoration(
          suffixIcon: InkWell(
            onTap:onTapIcon ,
            child: Icon(iconData),
          ),

          floatingLabelBehavior: FloatingLabelBehavior.always,
          contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 20),
          hintText: hintText,
          label: Container(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Text(labletext),
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),
    );
  }
}
