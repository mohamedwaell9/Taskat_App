import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import 'package:taskat/Core/colors.dart';
import 'package:taskat/Core/textStyle.dart';
import 'package:taskat/widgets/color_circle.dart';
import 'package:taskat/widgets/custom_text_feild.dart';
import 'package:taskat/widgets/error_dialog.dart';
import 'package:taskat/widgets/main_button.dart';

class AddtaskScreen extends StatefulWidget {
  const AddtaskScreen({super.key});

  @override
  State<AddtaskScreen> createState() => _AddtaskScreenState();
}

class _AddtaskScreenState extends State<AddtaskScreen> {
  int? selectedColor = 0;
  var titleController = TextEditingController();
  var descController = TextEditingController();
  var dateController = TextEditingController(
    text: DateFormat.yMd().format(DateTime.now()),
  );
  var startTimeController = TextEditingController(
    text: DateFormat.jm().format(DateTime.now()),
  );
  var endTimeController = TextEditingController(
    text: DateFormat.jm().format(DateTime.now()),
  );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            errorDialog(context, "You discard creating this task");
            setState(() {
              Navigator.pop(context);
            });
          },
          icon: Icon(Icons.arrow_back_rounded, color: Appcolor.primaryColor),
        ),
        centerTitle: true,
        title: Text(
          "Add Task",
          style: AppStyles.title(color: Appcolor.primaryColor),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Title", style: AppStyles.semi(color: Appcolor.darkColor)),
              SizedBox(height: 5.h),
              CustomTextFeild(controller: titleController, hint: "Enter title"),
              SizedBox(height: 10.h),
              Text(
                "Description",
                style: AppStyles.semi(color: Appcolor.darkColor),
              ),
              SizedBox(height: 5.h),
              CustomTextFeild(
                maxLines: 3,
                controller: descController,
                hint: "Enter description",
              ),
              SizedBox(height: 10.h),
              Text("Date", style: AppStyles.semi(color: Appcolor.darkColor)),
              SizedBox(height: 5.h),
              TextFormField(
                readOnly: true,
                controller: dateController,
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime(2030),
                  );

                  if (pickedDate != null) {
                    setState(() {
                      dateController.text = DateFormat(
                        'yyyy-MM-dd',
                      ).format(pickedDate);
                    });
                  }
                },
                decoration: InputDecoration(
                  //hint: Text(dateController.text, style: AppStyles.regular()),
                  suffixIcon: Icon(Icons.calendar_month_outlined),
                ),
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Start Time",
                          style: AppStyles.semi(color: Appcolor.darkColor),
                        ),
                        SizedBox(height: 5.h),
                        TextFormField(
                          readOnly: true,
                          controller: startTimeController,
                          onTap: () async {
                            TimeOfDay? pickedTime = await showTimePicker(
                              context: context,
                              initialTime: TimeOfDay.now(),
                            );

                            if (pickedTime != null) {
                              setState(() {
                                startTimeController.text = pickedTime.format(
                                  context,
                                );
                              });
                            }
                          },
                          decoration: InputDecoration(
                            hint: Text("09:05", style: AppStyles.regular()),
                            suffixIcon: Icon(Icons.access_time),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "End Time",
                          style: AppStyles.semi(color: Appcolor.darkColor),
                        ),
                        SizedBox(height: 5.h),
                        TextFormField(
                          readOnly: true,
                          onTap: () async {
                            TimeOfDay? pickedTime = await showTimePicker(
                              context: context,
                              initialTime: TimeOfDay.now(),
                            );

                            if (pickedTime != null) {
                              setState(() {
                                endTimeController.text = pickedTime.format(
                                  context,
                                );
                              });
                            }
                          },
                          decoration: InputDecoration(
                            hint: Text("09:05", style: AppStyles.regular()),
                            suffixIcon: Icon(Icons.access_time),
                          ),
                          controller: endTimeController,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 5.h),
              Text("Color", style: AppStyles.semi()),
              SizedBox(height: 5.h),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedColor = 0;
                      });
                    },
                    child: CircleAvatar(
                      backgroundColor: Appcolor.primaryColor,
                      child: selectedColor == 0
                          ? Icon(Icons.check, color: Colors.white)
                          : null,
                    ),
                  ),
                  SizedBox(width: 10),

                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedColor = 1;
                      });
                    },
                    child: CircleAvatar(
                      backgroundColor: Appcolor.orangeColor,
                      child: selectedColor == 1
                          ? Icon(Icons.check, color: Colors.white)
                          : null,
                    ),
                  ),
                  SizedBox(width: 10),

                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedColor = 2;
                      });
                    },
                    child: CircleAvatar(
                      backgroundColor: Appcolor.pinkColor,
                      child: selectedColor == 2
                          ? Icon(Icons.check, color: Colors.white)
                          : null,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(20.w),
        child: main_button(
          width: double.infinity,
          title: "Create Task",
          onPress: () async {
            var box = Hive.box('taskBox');

            var taskData = {
              'title': titleController.text,
              'description': descController.text,
              'date': dateController.text,
              'startTime': startTimeController.text,
              'endTime': endTimeController.text,
              'color': selectedColor,
              'isCompleted': false,
            };

            await box.add(taskData);
              Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
