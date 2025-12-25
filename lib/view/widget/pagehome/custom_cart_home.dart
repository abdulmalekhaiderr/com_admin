import 'package:cached_network_image/cached_network_image.dart';
import 'package:com_admin/link_api.dart';
import 'package:flutter/material.dart';
class CustomCartHome extends StatelessWidget {
  final String text;
  final String imagecategories;
  final void Function()? onClick;

  const CustomCartHome({
    super.key,
    required this.text,
    required this.imagecategories,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onClick,
      child: Card(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Image.asset(
               imagecategories,
           width: 70,
            ),
            // Image.asset(AppImageAsset1.person, width: 100),
            Text(text),
          ],
        ),
      ),
    );
  }
}
