import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:taskat/Core/constants/colors.dart';
import 'package:taskat/Core/constants/images.dart';
import 'package:taskat/Core/constants/textStyle.dart';
import 'package:taskat/Core/functions/error_dialog.dart';
import 'package:taskat/Core/services/local_helper.dart';
import 'package:taskat/Pages/home_screen.dart';
import 'package:taskat/widgets/main_button.dart';
import 'package:taskat/widgets/custom_text_feild.dart';
import 'package:hive_flutter/hive_flutter.dart';

class Uploadscreen extends StatefulWidget {
  const Uploadscreen({super.key});

  @override
  State<Uploadscreen> createState() => _UploadscreenState();
}

class _UploadscreenState extends State<Uploadscreen> {
  String path = "";
  var nameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        actions: [
          TextButton(
            onPressed: () {
              if (path.isNotEmpty && nameController.text.isNotEmpty) {
                LocalHelper.putUser(LocalHelper.kImage,path);
                LocalHelper.putUser(LocalHelper.kName,nameController.text);
                setState(() {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                  );
                });
              } else if (path.isNotEmpty && nameController.text.isEmpty) {
                errorDialog(context, "Enter Your Name");
              } else if (path.isEmpty && nameController.text.isNotEmpty) {
                errorDialog(context, "Upload Your Photo");
              } else {
                errorDialog(context, "Upload Your Photo & Enter Your Name");
              }
            },
            child: Text(
              "Done",
              style: AppStyles.regular(color: Appcolor.primaryColor),
            ),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 80.r,
                  backgroundColor: Appcolor.primaryColor,
                  backgroundImage: path.isNotEmpty
                      ? FileImage(File(path))
                      : AssetImage(Appimages.emptyUser),
                ),
                SizedBox(height: 20.h),
                main_button(
                  onPress: () {
                    uploadimage(isCamera: true);
                  },
                  title: "Upload from camera",
                  width: 320.w,
                ),
                SizedBox(height: 10.h),
                main_button(
                  onPress: () {
                    uploadimage(isCamera: false);
                  },
                  title: "Upload from gallery",
                  width: 320.w,
                ),
                Divider(height: 60.h),
                CustomTextFeild(hint: "Enter your name", controller: nameController),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> uploadimage({required bool isCamera}) async {
    XFile? file = await ImagePicker().pickImage(
      source: isCamera ? ImageSource.camera : ImageSource.gallery,
    );
    setState(() {
      if (file != null) {
        path = file.path;
      }
    });
  }
}
