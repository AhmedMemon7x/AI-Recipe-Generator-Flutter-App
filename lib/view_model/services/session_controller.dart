import 'package:shared_preferences/shared_preferences.dart';

class SessionController {
  static final SessionController _session=SessionController._internal();
  String? userId;

  factory SessionController(){
    return _session;
  }
  SessionController._internal(){

  }

  Future<void> saveSession(String uid) async {
    userId = uid;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_id', uid);
  }

  // ✅ Call this in main.dart before runApp
  Future<void> restoreSession() async {
    final prefs = await SharedPreferences.getInstance();
    userId = prefs.getString('user_id');
  }

  // ✅ Call this on Sign Out
  Future<void> clearSession() async {
    userId = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_id');
  }

  bool get isLoggedIn => userId != null;
}