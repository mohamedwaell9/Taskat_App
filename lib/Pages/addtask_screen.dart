import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import 'package:taskat/Core/constants/colors.dart';
import 'package:taskat/Core/constants/textStyle.dart';
import 'package:taskat/Core/functions/error_dialog.dart';
import 'package:taskat/Core/models/task_model.dart';
import 'package:taskat/Core/services/local_helper.dart';
import 'package:taskat/Pages/home_screen.dart';
import 'package:taskat/widgets/custom_text_feild.dart';
import 'package:taskat/widgets/main_button.dart';
import 'package:taskat/widgets/TaskColorPicker.dart';
import 'package:taskat/widgets/CustomPickerField.dart';

class AddtaskScreen extends StatefulWidget {
  const AddtaskScreen({super.key});

  @override
  State<AddtaskScreen> createState() => _AddtaskScreenState();
}

class _AddtaskScreenState extends State<AddtaskScreen> {
  int selectedColor = 0;
  final titleController = TextEditingController();
  final descController = TextEditingController();
  final dateController = TextEditingController();
  final startTimeController = TextEditingController();
  final endTimeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var formKey = GlobalKey<FormState>();
    int id = DateTime.now().millisecondsSinceEpoch;
    return Scaffold(
      appBar: _buildAppBar(context),
      body: Padding(
        padding: EdgeInsets.all(20.w),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- Task Title Input ---

                _buildLabel("Title"),
                CustomTextFeild(
                  controller: titleController,
                  hint: "Enter title",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter task title";
                    } else {
                      return null;
                    }
                  },
                ),
                SizedBox(height: 10.h),

                // --- Task Description Input ---
                _buildLabel("Description"),
                CustomTextFeild(
                  maxLines: 3,
                  controller: descController,
                  hint: "Enter description",
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter task description";
                    } else {
                      return null;
                    }
                  },
                ),
                SizedBox(height: 10.h),

                // --- Task Date Picker (Custom Widget Used Here) ---
                _buildLabel("Date"),
                CustomPickerField(
                  controller: dateController,
                  hint: "Select Date",
                  icon: Icons.calendar_month_outlined,
                  onTap: () => _showDatePicker(),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter task date";
                    } else {
                      return null;
                    }
                  },
                ),
                SizedBox(height: 10.h),

                // --- Task Time Pickers (Custom Widget Used Here) ---
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel("Start Time"),
                          CustomPickerField(
                            controller: startTimeController,
                            hint: "09:00 AM",
                            icon: Icons.access_time,
                            onTap: () => _showTimePicker(startTimeController),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter task start time";
                              } else {
                                return null;
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel("End Time"),
                          CustomPickerField(
                            controller: endTimeController,
                            hint: "10:00 PM",
                            icon: Icons.access_time,
                            onTap: () => _showTimePicker(endTimeController),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "Please enter task end time";
                              } else {
                                return null;
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15.h),

                // --- Task Color Selection (Custom Widget Used Here) ---
                _buildLabel("Color"),
                TaskColorPicker(
                  selectedColor: selectedColor,
                  onColorSelected: (index) {
                    setState(() => selectedColor = index);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(20.w),
        child: main_button(
          width: double.infinity,
          title: "Create Task",
          onPress: () async {
            if (formKey.currentState!.validate()) {
              await LocalHelper.putTask(
                id.toString(),
                TaskModel(
                  title: titleController.text,
                  description: descController.text,
                  date: dateController.text,
                  startTime: startTimeController.text,
                  endTime: endTimeController.text,
                  color: selectedColor,
                  isCompleted: false,
                ),
              );
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => HomeScreen(),)
              );
            }
          },
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // UI Components (Helper Methods)
  // ---------------------------------------------------------------------------

  // Standard Header for input sections
  Widget _buildLabel(String label) {
    return Padding(
      padding: EdgeInsets.only(bottom: 5.h),
      child: Text(
        label,
        style: AppStyles.semi(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.white
              : Colors.black,
        ),
      ),
    );
  }

  // Refactored AppBar for cleaner UI
  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: 0,
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: Icon(Icons.arrow_back_rounded, color: Appcolor.primaryColor),
      ),
      centerTitle: true,
      title: Text(
        "Add Task",
        style: AppStyles.title(color: Appcolor.primaryColor),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Functional Logic (Methods)
  // ---------------------------------------------------------------------------

  // Handle Date Selection logic
  Future<void> _showDatePicker() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (pickedDate != null) {
      setState(() {
        dateController.text = DateFormat('yyyy-MM-dd').format(pickedDate);
      });
    }
  }

  // Handle Time Selection logic
  Future<void> _showTimePicker(TextEditingController controller) async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (pickedTime != null) {
      setState(() {
        controller.text = pickedTime.format(context);
      });
    }
  }
}
