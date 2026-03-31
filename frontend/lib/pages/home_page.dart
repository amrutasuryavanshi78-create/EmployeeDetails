import 'package:flutter/material.dart';
import '../model/employee.dart';
import 'package:ems_curd/pages/service/api_service.dart';
import 'add_employee.dart';
import 'edit_employee.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Employee> list = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    list = await ApiService.getAll();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Employees')),
      body: ListView.builder(
        itemCount: list.length,
        itemBuilder: (c, i) => ListTile(
          title: Text(list[i].name),
          subtitle: Text('₹${list[i].salary}'),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EditEmployee(emp: list[i], onSave: load),
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () async {
                  await ApiService.delete(list[i].id!);
                  load();
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => AddEmployee(onSave: load)),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
