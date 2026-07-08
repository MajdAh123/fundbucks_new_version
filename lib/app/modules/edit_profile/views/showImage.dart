import 'dart:io';

import 'package:flutter/material.dart';
import 'package:fundbucks/app/utils/colors.dart';
import 'package:get/get.dart';
import 'package:get/state_manager.dart';

class ShowImage extends StatelessWidget {
  const ShowImage({super.key, required this.isfile, required this.imagePath});
  final bool isfile;
  final String imagePath;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: (){
          Get.back();
        }, icon: Icon(Icons.arrow_back_ios,color: mainColor,)),
      ),
        body: Center(
      child: isfile ? Image.file(File(imagePath)) : Image.network(imagePath),
    ));
  }
}
