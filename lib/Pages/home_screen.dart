import 'dart:io';

import 'package:date_picker_timeline/date_picker_timeline.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:taskat/Core/colors.dart';
import 'package:taskat/Core/images.dart';
import 'package:taskat/Core/textStyle.dart';
import 'package:intl/intl.dart';
import 'package:taskat/Pages/addtask_screen.dart';
import 'package:taskat/widgets/main_button.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:taskat/widgets/task_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Color _getTaskColor(int index) {
    switch (index) {
      case 0:
        return Appcolor.primaryColor;
      case 1:
        return Appcolor.orangeColor;
      case 2:
        return Appcolor.pinkColor;
      default:
        return Appcolor.primaryColor;
    }
  }

  DateTime currentDate = DateTime.now();
  DateTime selectedDate = DateTime.now();
  @override
  Widget build(BuildContext context) {
    var box = Hive.box('taskBox');
    List tasks = box.values.toList();
    var userBox = Hive.box('userBox');
    String name = userBox.get("name");
    String image = userBox.get("image");
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hello,$name",
                        style: AppStyles.medium(color: Appcolor.primaryColor),
                      ),
                      Text("Have A Nice Day", style: AppStyles.regular()),
                    ],
                  ),
                  Spacer(),
                  CircleAvatar(
                    backgroundColor: Appcolor.primaryColor,
                    radius: 33.r,
                    child: CircleAvatar(
                      backgroundImage: FileImage(File(image)),
                      radius: 30.r,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        DateFormat.yMMMMd().format(selectedDate),
                        style: AppStyles.medium(),
                      ),
                      Text(
                        selectedDate.day == DateTime.now().day
                            ? "Today"
                            : DateFormat('EEEE').format(selectedDate),
                        style: AppStyles.medium(),
                      ),
                    ],
                  ),
                  main_button(
                    title: "+ Add Task",
                    width: 150.w,
                    onPress: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => AddtaskScreen(),
                          ),
                        );
                    },
                  ),
                ],
              ),
              SizedBox(height: 20.h),
              SizedBox(
                height: 100,
                child: ListView.separated(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (context, index) {
                    DateTime currentDate = DateTime.now().add(
                      Duration(days: index),
                    );
                    bool isSelected =
                        selectedDate.day == currentDate.day &&
                        selectedDate.month == currentDate.month &&
                        selectedDate.year == currentDate.year;
                    return InkWell(
                      onTap: () {
                        setState(() {
                          selectedDate = currentDate;
                        });
                      },
                      child: Container(
                        width: 80,
                        height: 100,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Appcolor.primaryColor
                              : Appcolor.wite,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: isSelected
                                ? Appcolor.primaryColor
                                : Appcolor.greyColor,
                          ),
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: Text(
                                DateFormat.MMM().format(
                                  DateTime.now().add(Duration(days: index)),
                                ),
                                style: AppStyles.regular(
                                  color: isSelected
                                      ? Appcolor.wite
                                      : Colors.black,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                DateFormat.d().format(
                                  DateTime.now().add(Duration(days: index)),
                                ),
                                style: AppStyles.title(
                                  color: isSelected
                                      ? Appcolor.wite
                                      : Colors.black,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                DateFormat.E().format(
                                  DateTime.now().add(Duration(days: index)),
                                ),
                                style: AppStyles.regular(
                                  color: isSelected
                                      ? Appcolor.wite
                                      : Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(width: 10.w);
                  },
                  itemCount: 365,
                ),
              ),
              SizedBox(height: 20.h),
              //task_card(color: Appcolor.primaryColor),
              //task_card(color: Appcolor.pinkColor),
              //task_card(color: Appcolor.orangeColor),
              // جوه الـ Scaffold في صفحة الهوم
              Expanded(
                child: ValueListenableBuilder(
                  valueListenable: Hive.box('taskBox').listenable(),
                  builder: (context, box, child) {
                    // السطر السحري: بنحول التاريخ المختار لنص عشان نقارنه باللي متخزن
                    String formattedDate = DateFormat(
                      'yyyy-MM-dd',
                    ).format(selectedDate);
                
                    // تصفية التاسكات: هات بس اللي تاريخها زي التاريخ المختار في الشريط
                    var tasks = box.values.where((task) {
                      return task['date'] == formattedDate;
                    }).toList();
                
                    // لو مفيش تاسكات لليوم ده اعرض الصورة
                    //if (tasks.isEmpty) {
                    //  return Center(
                    //    child: Column(
                    //      mainAxisAlignment: MainAxisAlignment.center,
                    //      children: [
                    //        Image.asset(
                    //          'assets/images/no_tasks.png',
                    //          width: 200.w,
                    //        ),
                    //        SizedBox(height: 20.h),
                    //        Text(
                    //          "No tasks for this day!",
                    //          style: AppStyles.medium(),
                    //        ),
                    //      ],
                    //    ),
                    //  );
                    //}
                
                    // عرض التاسكات المفلترة
                    return ListView.builder(
                      itemCount: tasks.length,
                      itemBuilder: (context, index) {
                        var currentTask = tasks[index];
                        return task_card(
                          title: currentTask['title'],
                          description: currentTask['description'],
                          time:
                              "${currentTask['startTime']} - ${currentTask['endTime']}",
                          // بنبعت الـ index بتاع اللون عشان الـ TaskCard يلون نفسه
                          color: _getTaskColor(currentTask['color']),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
