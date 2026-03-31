class Employee {
  int? id;
  String name;
  double salary;

  Employee({
    this.id,
    required this.name,
    required this.salary,
  });

  // JSON → Dart
  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id'],
      name: json['name'],
      salary: (json['salary'] as num).toDouble(),
    );
  }

  // Dart → JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'salary': salary,
    };
  }
}
