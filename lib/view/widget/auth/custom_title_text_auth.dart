import 'package:flutter/material.dart';

class Customtitletext extends StatelessWidget {
  final String titletext;
  const Customtitletext({super.key, required this.titletext});

  @override
  Widget build(BuildContext context) {
    return  Text(
      textAlign: TextAlign.center,
      titletext,
      style: Theme.of(context).textTheme.headlineMedium,
    );
  }
}
