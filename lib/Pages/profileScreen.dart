import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';
import 'package:image_picker/image_picker.dart';
import 'package:taskat/Core/constants/colors.dart';
import 'package:taskat/Core/services/local_helper.dart';
import 'package:taskat/widgets/custom_text_feild.dart';
import 'package:taskat/widgets/main_button.dart';

class Profilescreen extends StatefulWidget {
  const Profilescreen({super.key});

  @override
  State<Profilescreen> createState() => _ProfilescreenState();
}

class _ProfilescreenState extends State<Profilescreen> {
  String path = "";
  final nameController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var userBox = Hive.box('userBox');
    String name = userBox.get("name");
    String image = userBox.get("image");
    return Scaffold(
      appBar: AppBar(
        //backgroundColor: Colors.white,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_outlined, color: Appcolor.primaryColor),
        ),
        actions: [
          IconButton(
            onPressed: () async {
              final currentMode =
                  LocalHelper.getUser(LocalHelper.kMode) as bool? ?? false;
              await LocalHelper.putUser(LocalHelper.kMode, !currentMode);
            },
            tooltip: Theme.of(context).brightness == Brightness.dark
                ? "Switch to light theme"
                : "Switch to dark theme",
            icon: Icon(
              Theme.of(context).brightness == Brightness.dark
                  ? Icons.light_mode
                  : Icons.dark_mode,
              color: Appcolor.primaryColor,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      constraints: BoxConstraints(maxHeight: 200.h),
                      context: context,
                      builder: (contest) => Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Color(0xff121212)
                              : Colors.white,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(20),
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              main_button(
                                onPress: () {
                                  uploadimage(isCamera: true);
                                },
                                title: "Upload from camera",
                                width: double.infinity,
                              ),
                              SizedBox(height: 10.h),
                              main_button(
                                onPress: () {
                                  uploadimage(isCamera: false);
                                },
                                title: "Upload from gallery",
                                width: double.infinity,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 80.r,
                        backgroundColor: const Color.fromARGB(
                          255,
                          245,
                          245,
                          245,
                        ),
                        child: CircleAvatar(
                          radius: 65.r,
                          backgroundImage: FileImage(File(image)),
                        ),
                      ),
                      Positioned(
                        bottom: 12.h,
                        right: 12.w,
                        child: Icon(
                          Icons.camera_alt_rounded,
                          color: Appcolor.primaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(color: Appcolor.primaryColor, height: 90.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Appcolor.primaryColor,
                      ),
                    ),
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.white,
                      foregroundColor: Appcolor.primaryColor,
                      child: IconButton(
                        onPressed: () {
                          showModalBottomSheet(
                            constraints: BoxConstraints(maxHeight: 200.h),
                            context: context,
                            builder: (contest) => Container(
                              decoration: BoxDecoration(
                                color:
                                    Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? Color(0xff121212)
                                    : Colors.white,
                                borderRadius: BorderRadius.vertical(
                                  top: Radius.circular(20),
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(25),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    CustomTextFeild(
                                      hint: name,
                                      controller: nameController,
                                    ),
                                    main_button(
                                      title: "Update Your Name",
                                      width: double.infinity,
                                      onPress: () {
                                        if (nameController.text.isNotEmpty) {
                                          setState(() {
                                            LocalHelper.putUser(
                                              LocalHelper.kName,
                                              nameController.text,
                                            );
                                          });
                                          Navigator.pop(context);
                                        }
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                        icon: Icon(
                          Icons.edit_outlined,
                          color: Appcolor.primaryColor,
                          size: 30,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> uploadimage({required bool isCamera}) async {
    final ImagePicker picker = ImagePicker();
    final XFile? file = await picker.pickImage(
      source: isCamera ? ImageSource.camera : ImageSource.gallery,
    );

    if (file != null) {
      LocalHelper.putUser(LocalHelper.kImage, file.path);

      setState(() {
        path = file.path;
      });
    }
  }
}
