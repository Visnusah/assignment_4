import 'package:flutter/material.dart';
import 'employee_model.dart';

class EmployeeController {
  static final EmployeeController instance = EmployeeController._();
  EmployeeController._();

  final formKey = GlobalKey<FormState>();
  final idController = TextEditingController();
  final fullNameController = TextEditingController();
  final departmentController = TextEditingController();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final avatarController = TextEditingController();

  String selectedGender = 'Male';

  static final List<Employee> savedEmployees = [];
  static String? pendingMessage;

  void submit() {
    final employee = Employee(
      employeeId: idController.text.trim(),
      fullName: fullNameController.text.trim(),
      gender: selectedGender,
      department: departmentController.text.trim(),
      username: usernameController.text.trim(),
      password: passwordController.text,
      avatar: avatarController.text.trim().isNotEmpty ? avatarController.text.trim() : null,
    );
    savedEmployees.add(employee);
    pendingMessage = 'Employee "${employee.fullName}" saved successfully!';
    _clear();
  }

  void _clear() {
    idController.clear();
    fullNameController.clear();
    departmentController.clear();
    usernameController.clear();
    avatarController.clear();
    passwordController.clear();
    selectedGender = 'Male';
    formKey.currentState?.reset();
  }
}
