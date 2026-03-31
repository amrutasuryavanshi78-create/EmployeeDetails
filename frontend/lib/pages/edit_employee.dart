import 'package:ems_curd/pages/service/api_service.dart';
import 'package:flutter/material.dart';
import '../model/employee.dart';
import 'model/employee.dart';
import 'services/api_service.dart';

class EditEmployee extends StatelessWidget {
  final Employee emp;
  final Function onSave;

  EditEmployee({required this.emp, required this.onSave, super.key});

  @override
  Widget build(BuildContext context) {
    final n = TextEditingController(text: emp.name);
    final s = TextEditingController(text: emp.salary.toString());

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Employee')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: n, decoration: const InputDecoration(labelText: 'Name')),
            TextField(controller: s, decoration: const InputDecoration(labelText: 'Salary')),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                emp.name = n.text;
                emp.salary = double.parse(s.text);
                await ApiService.update(emp);
                onSave();
                Navigator.pop(context);
              },
              child: const Text('Update'),
            ),
          ],
        ),
      ),
    );
  }
}
