import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:taskat/Core/constants/colors.dart';
import 'package:taskat/Core/constants/images.dart';
import 'package:taskat/Core/constants/textStyle.dart';
import 'package:taskat/Pages/home_screen.dart';
import 'package:taskat/Pages/upload_screen.dart';
import 'package:hive_flutter/hive_flutter.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 5), () {
      var box = Hive.box('userBox');
      bool isUploaded = box.get('name') != null;
      if (isUploaded) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const Uploadscreen()),
        );
      }
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(
              Appimages.logo,
              width: 200.w,
              height: 200.h,
              fit: BoxFit.contain,
            ),
            Text(
              "Taskati",
              style: AppStyles.medium(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : Colors.black,
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              "It's Time To Get Organized",
              style: AppStyles.regular(color: Appcolor.greyColor),
            ),
          ],
        ),
      ),
    );
  }
}
