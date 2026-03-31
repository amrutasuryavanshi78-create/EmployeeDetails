import 'package:ems_curd/pages/service/api_service.dart';
import 'package:flutter/material.dart';
import '../model/employee.dart';
import 'services/api_service.dart';

class AddEmployee extends StatelessWidget {
  final Function onSave;
  AddEmployee({required this.onSave, super.key});

  final n = TextEditingController();
  final s = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Employee')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(controller: n, decoration: const InputDecoration(labelText: 'Name')),
            TextField(controller: s, decoration: const InputDecoration(labelText: 'Salary')),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await ApiService.add(Employee(name: n.text, salary: double.parse(s.text)));
                onSave();
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
