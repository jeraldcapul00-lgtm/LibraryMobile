import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  String? _userId;
  String? _name;
  String? _email;

  bool get isAuthenticated => _userId != null;
  String get name => _name ?? '';
  String get email => _email ?? '';

  Future<bool> login(String email, String password) async {
    // mock login delay
    await Future.delayed(const Duration(seconds: 1));
    // In a real app you'd talk to an auth service
    _userId = 'user123';
    _name = 'John Doe';
    _email = email;
    notifyListeners();
    return true;
  }

  Future<bool> signup(String name, String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    _userId = 'user123';
    _name = name;
    _email = email;
    notifyListeners();
    return true;
  }

  void logout() {
    _userId = null;
    _name = null;
    _email = null;
    notifyListeners();
  }
}
