import 'package:ems_curd/pages/employee_management_system.dart';
import 'package:ems_curd/pages/home_page.dart';
import 'package:ems_curd/pages/login_page.dart';
import 'package:flutter/material.dart';
import 'pages/home.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Employee App',
      home: EmployeeManagementPage(),
    );
  }
}
