import 'package:flutter/cupertino.dart';

class AuthNotifier extends ChangeNotifier {
  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  void login() {
    _isLoggedIn = true;
    Future.microtask(() {
      notifyListeners();
    });


    debugPrint("AuthNotifier: Login called");
  }
  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }


  /// 🔥 ADD THIS
  void refresh() {
    notifyListeners();
  }
}

final authNotifier = AuthNotifier();