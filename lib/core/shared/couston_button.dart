import 'package:flutter/material.dart';
import '../constant/app_color.dart';

class CustomButton extends StatelessWidget {
  final String textButtom;
  final Function()? onPessed;
  const CustomButton({super.key, required this.textButtom, required this.onPessed});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:EdgeInsets.only(top: 20) ,
      child: MaterialButton(

        padding: EdgeInsets.only(bottom: 10),
        color: AppColor.primaryColor,
        shape: RoundedRectangleBorder(

          borderRadius: BorderRadius.circular(15),
        ),
        onPressed: onPessed,child: Text( textButtom,style: TextStyle(color: Colors.white),),),
    );
  }
}