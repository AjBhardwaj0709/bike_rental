import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  String _mobileNumber = "";
  String get mobileNumber => _mobileNumber;

  static const String dummyOtp = "1234";

  Future<void> login(String mobile) async {
    _mobileNumber = mobile;
    notifyListeners();
  }

  Future<bool> verifyOTP(String otp) async {
    if (otp == dummyOtp) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool("isLoggedIn", true);
      await prefs.setString("mobileNumber", _mobileNumber);

      _isLoggedIn = true;
      notifyListeners();
      return true;
    }

    return false;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.clear();

    _isLoggedIn = false;
    _mobileNumber = "";

    notifyListeners();
  }

  Future<void> checkLogin() async {
    final prefs = await SharedPreferences.getInstance();

    _isLoggedIn = prefs.getBool("isLoggedIn") ?? false;
    _mobileNumber = prefs.getString("mobileNumber") ?? "";

    notifyListeners();
  }
}
