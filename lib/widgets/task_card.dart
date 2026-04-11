import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:taskat/Core/colors.dart';
import 'package:taskat/Core/textStyle.dart';

class task_card extends StatelessWidget {
  const task_card({
    super.key, required this.color, required this.title, required this.description, required this.time, 
  });
  final Color color;
  final String title;
  final String description;
  final String time;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      width: double.infinity,
      height: 100.h,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: Padding(
        padding:  EdgeInsets.all(10.w),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppStyles.semi(color: Appcolor.wite),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                      Icon(Icons.access_time,size: 15.sp,color: Appcolor.wite,),
                      Gap(5.w),
                      Text(time,style: AppStyles.regular(color: Appcolor.wite),)
                    ],),
                  ),
                  Text(
                    description,
                    style: AppStyles.regular(color: Appcolor.wite),
                  ),
                ],
              ),
            ),
            Container(width: 1,height: double.maxFinite,
            decoration: BoxDecoration(color: Appcolor.wite),
            ),
            Gap(5.w),
            RotatedBox(quarterTurns: 3,
            child: Text("TODO",style: AppStyles.regular(color: Appcolor.wite),),
            )
          ],
        ),
      ),
    );
  }
}
