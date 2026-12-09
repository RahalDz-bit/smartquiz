import 'package:shared_preferences/shared_preferences.dart';

Future<String> GetUsenname() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();

  String username = await prefs.getString('username') ?? "";
  
  return username;



}

Future<String> GetDob() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();

  String dob = await prefs.getString('dob') ?? "";
  
  return dob;



}

Future<void> SaveUsernameAndDOB(String username, String dob) async {
  

  SharedPreferences prefs = await SharedPreferences.getInstance();
  
  
    await prefs.setString('username', username);
    await prefs.setString('dob', dob);
   
  
}
