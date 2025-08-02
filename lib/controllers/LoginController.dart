import 'package:flutter/material.dart';
import 'package:reachme/models/LoginModel.dart';

class LoginController {
  final LoginModel model;
  final GlobalKey<FormState> formKey;

  LoginController({required this.model, required this.formKey});

  bool validate() {
    final form = formKey.currentState;
    if (form != null && form.validate()) {
      form.save();
      return true;
    }
    return false;
  }

  // Simulate login process (replace with real auth later)
  Future<bool> login() async {
    await Future.delayed(const Duration(seconds: 2)); // fake delay
    // Simple check (email & password not empty)
    if (model.email == 'user@example.com' && model.password == 'password123') {
      return true;
    }
    return false;
  }
}