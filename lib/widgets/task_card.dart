import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:taskat/Core/constants/colors.dart';
import 'package:taskat/Core/constants/textStyle.dart';
import 'package:taskat/Core/models/task_model.dart';


class task_card extends StatelessWidget {
  const task_card({
    super.key, required this.model,  
  });
  final TaskModel model;

  Color _getTaskColor(int? index) {
    switch (index) {
      case 1:
        return Appcolor.orangeColor;
      case 2:
        return Appcolor.pinkColor;
      default:
        return Appcolor.primaryColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      width: double.infinity,
      height: 100.h,
      decoration: BoxDecoration(
        color: _getTaskColor(model.color),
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
                    model.title.toString(),
                    style: AppStyles.semi(color: Appcolor.wite),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                      Icon(Icons.access_time,size: 15.sp,color: Appcolor.wite,),
                      Gap(5.w),
                      Text("${model.startTime} : ${model.endTime}",style: AppStyles.regular(color: Appcolor.wite),)
                    ],),
                  ),
                  Text(
                    model.description.toString(),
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
            child: Text(
              model.isCompleted == true ? "DONE" : "TODO",
              style: AppStyles.regular(color: Appcolor.wite),
            ),
            )
          ],
        ),
      ),
    );
  }
}
