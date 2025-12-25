import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../constant/app_color.dart';

imageUploadCamera() async {
  final XFile? file = await ImagePicker().pickImage(
      source: ImageSource.camera, imageQuality: 90);
  if (file != null) {
    return File(file.path);
  }
  else {
    return null;
  }
}

fileUploadGallery([isSvg = false]) async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: isSvg ? [
        "svg",
        "SVG"
      ] : [
        "png",
        "PNG",
        "jpg",
        "jpeg"
      ]
  );
  if (result != null) {
    return File(result.files.single.path!);
  }
  else {
    return null;
  }
}

showButtomMenu(imageUploadCamera(), fileUploadGallery()) {
  Get.bottomSheet(
      Directionality(textDirection: TextDirection.rtl, child: Container(

        padding: EdgeInsets.all(10),
        height: 200,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              child: const Text("اختيار الصورة"
              , style: TextStyle(
                  fontSize: 22,color:  AppColor.primaryColor,fontWeight:FontWeight.bold
                ),
              ),
            ),
            const Padding(padding:  EdgeInsets.only(top: 10)),
            ListTile(
              onTap:() {
               imageUploadCamera();
               Get.back();
              },
              leading:const Icon(Icons.camera_alt,
              size: 40,
              ) ,
              title: Text(" صورة من الكاميرا ",style: TextStyle(fontSize: 20),),
            ),
            ListTile(
              onTap:() {
                fileUploadGallery();
                Get.back();
              },
              leading:const Icon(Icons.image,
                size: 40,
              ) ,
              title: Text(" صورة من  الاستوديو   ",style: TextStyle(fontSize: 20),),
            ),

          ],
        ),
      )));
}

class CategoriesmodelList {
  final String name;
  final int code;

  CategoriesmodelList({
    required this.name,
    required this.code,
  });
}
