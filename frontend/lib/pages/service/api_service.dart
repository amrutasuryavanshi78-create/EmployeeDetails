import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import '../../model/employee.dart';

class ApiService {
  static const String baseUrl =
  kIsWeb ? 'http://localhost:8080' : 'http://10.0.2.2:8080';

  static Future<List<Employee>> getAll() async {
    final res = await http.get(Uri.parse('$baseUrl/employees'));
    final List data = jsonDecode(res.body);
    return data.map((e) => Employee.fromJson(e)).toList();
  }

  static Future<void> add(Employee emp) async {
    await http.post(
      Uri.parse('$baseUrl/employees'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(emp.toJson()),
    );
  }

  static Future<void> update(Employee emp) async {
    await http.put(
      Uri.parse('$baseUrl/employees/${emp.id}'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(emp.toJson()),
    );
  }

  static Future<void> delete(int id) async {
    await http.delete(Uri.parse('$baseUrl/employees/$id'));
  }
}
