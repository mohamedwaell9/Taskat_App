import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:intl/intl.dart';
import 'package:taskat/Core/constants/colors.dart';
import 'package:taskat/Core/constants/images.dart';
import 'package:taskat/Core/constants/textStyle.dart';
import 'package:taskat/Core/services/local_helper.dart';
import 'package:taskat/Pages/addtask_screen.dart';
import 'package:taskat/Pages/profileScreen.dart';
import 'package:taskat/widgets/main_button.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:taskat/widgets/task_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DateTime selectedDate = DateTime.now();
  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 20.h),
          child: Column(
            children: [
              ValueListenableBuilder(
                valueListenable: LocalHelper.userBox.listenable(),
                builder: (context, value, child) {
                  String name = LocalHelper.getUser(LocalHelper.kName);
                  String image = LocalHelper.getUser(LocalHelper.kImage);
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hello,$name",
                            style: AppStyles.medium(
                              color: Appcolor.primaryColor,
                            ),
                          ),
                          Text(
                            "Have A Nice Day",
                            style: AppStyles.regular(
                              color:
                                  Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      CircleAvatar(
                        backgroundColor: Appcolor.primaryColor,
                        radius: 33.r,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Profilescreen(),
                              ),
                            );
                          },
                          child: CircleAvatar(
                            backgroundImage: image.isNotEmpty
                                ? FileImage(File(image))
                                : const AssetImage(Appimages.emptyUser)
                                      as ImageProvider,
                            radius: 30.r,
                          ),
                        ),
                      ),
                    ],
                  );
                },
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
                        style: AppStyles.medium(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : Colors.black,
                        ),
                      ),
                      Text(
                        selectedDate.year == DateTime.now().year &&
                                selectedDate.month == DateTime.now().month &&
                                selectedDate.day == DateTime.now().day
                            ? "Today"
                            : DateFormat('EEEE').format(selectedDate),
                        style: AppStyles.medium(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : Colors.black,
                        ),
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
                        width: 80.w,
                        height: 100.h,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Appcolor.primaryColor
                              : (isDark ? Appcolor.darkColor : Appcolor.wite),
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: isSelected
                                ? Appcolor.primaryColor
                                : (isDark
                                      ? Colors.grey[800]!
                                      : Appcolor.greyColor),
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
                                      : (isDark ? Colors.white : Colors.black),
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
                                      : (isDark ? Colors.white : Colors.black),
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
                                      : (isDark ? Colors.white : Colors.black),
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

              Expanded(
                child: ValueListenableBuilder(
                  valueListenable: LocalHelper.taskBox.listenable(),
                  builder: (context, _, child) {
                    final formattedDate = DateFormat(
                      'yyyy-MM-dd',
                    ).format(selectedDate);
                    final tasks = LocalHelper.getTasksForDate(formattedDate);

                    if (tasks.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Lottie.asset(Appimages.emptyTask, width: 200.w),
                            SizedBox(height: 20.h),
                            Text(
                              "No tasks for this day!",
                              style: AppStyles.medium(
                                color:
                                    Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? Colors.white
                                    : Colors.black,
                              ),
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: tasks.length,
                      itemBuilder: (context, index) {
                        final taskEntry = tasks[index];
                        final currentTask = taskEntry.value;
                        return Dismissible(
                          key: ValueKey(taskEntry.key),

                          background: Container(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            alignment: Alignment.centerLeft,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Icon(Icons.delete, color: Colors.white),
                          ),

                          secondaryBackground: Container(
                            padding: EdgeInsets.symmetric(horizontal: 20.w),
                            alignment: Alignment.centerRight,
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Icon(
                              Icons.check_circle,
                              color: Colors.white,
                            ),
                          ),

                          onDismissed: (direction) async {
                            if (direction == DismissDirection.startToEnd) {
                              await LocalHelper.deleteTask(taskEntry.key);
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    behavior: SnackBarBehavior.floating,
                                    margin: EdgeInsets.all(10.r),
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(10.r),
                                    ),
                                    backgroundColor: Colors.red,
                                    content: Text(
                                      "Task Deleted",
                                      style: AppStyles.regular(
                                        color: Appcolor.wite,
                                      ),
                                    ),
                                  ),
                                );
                              }
                            } else {
                              currentTask.isCompleted = true;
                              await LocalHelper.updateTask(
                                taskEntry.key,
                                currentTask,
                              );
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    behavior: SnackBarBehavior.floating,
                                    margin: EdgeInsets.all(10.r),
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                          BorderRadiusGeometry.circular(10.r),
                                    ),
                                    backgroundColor: Colors.green,
                                    content: Text(
                                      "Task Completed",
                                      style: AppStyles.regular(
                                        color: Appcolor.wite,
                                      ),
                                    ),
                                  ),
                                );
                              }
                            }
                          },

                          child: task_card(
                            model: currentTask,
                          ),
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
