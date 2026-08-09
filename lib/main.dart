import 'package:flutter/material.dart';

import 'controllers/attendance_controller.dart';
import 'themes/app_theme.dart';
import 'views/registration_page.dart';

void main() {
  final AttendanceController attendanceController =
      AttendanceController();

  runApp(
    ChurchAttendanceApp(
      controller: attendanceController,
    ),
  );
}

class ChurchAttendanceApp extends StatelessWidget {
  final AttendanceController controller;

  const ChurchAttendanceApp({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Church Attendance',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      home: RegistrationPage(
        controller: controller,
      ),
    );
  }
}