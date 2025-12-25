import 'package:flutter/material.dart';

import 'app_color.dart';

ThemeData themeEnglish = ThemeData(
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: AppColor.secaundColor,
  ),
  fontFamily: "PlayfairDisplay",
  appBarTheme: AppBarTheme(
iconTheme: IconThemeData(
  color: Colors.white
),
    backgroundColor:AppColor.secaundColor,
    centerTitle: true,
    titleTextStyle: TextStyle(
      fontSize: 24,
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontFamily: "Cairo",
    ),
    // color: AppColor.secaundColor
  ),
  textTheme: TextTheme(
    headlineSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
    headlineMedium: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
    bodySmall: TextStyle(fontSize: 14, height: 1.5, color: AppColor.grey),
  ),
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
);

ThemeData themeArabc = ThemeData(
  fontFamily: "Cairo",
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: AppColor.secaundColor,
  ),
  appBarTheme: AppBarTheme(
    centerTitle: true,
    iconTheme: IconThemeData(color: AppColor.secaundColor),
    titleTextStyle: TextStyle(
      color: AppColor.secaundColor,
      fontWeight: FontWeight.bold,
      fontFamily: "Cairo",
    ),
    color: Colors.grey[50],
  ),
  textTheme: TextTheme(
    headlineSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
    headlineMedium: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
    bodySmall: TextStyle(fontSize: 14, height: 1.5, color: AppColor.grey),
  ),
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
);
