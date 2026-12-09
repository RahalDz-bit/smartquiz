import 'package:shared_preferences/shared_preferences.dart';


//dart and flutter
Future<int> GetDartandFlutterScoreandProgress(score) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();

  int BestScore = await prefs.getInt('BestScoreDF') ?? 0;
  
  return BestScore;



}

Future<void> SaveDartandFlutterScoreandProgress(int score, int BestScore) async {
  

  SharedPreferences prefs = await SharedPreferences.getInstance();
  
  if (score > BestScore) {
    await prefs.setInt('BestScoreDF', score);
   
  }
}



//algorithm

Future<int> GetalgorithmScoreandProgress(score) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();

  int BestScore = await prefs.getInt('BestScoreALG') ?? 0;
  
  return BestScore;



}

Future<void> SavealgorithmScoreandProgress(int score, int BestScore) async {
  

  SharedPreferences prefs = await SharedPreferences.getInstance();
  
  if (score > BestScore) {
    await prefs.setInt('BestScoreALG', score);
   
  }
}



//general tech

Future<int> GetgeneralTechScoreandProgress(score) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();

  int BestScore = await prefs.getInt('BestScoreGT') ?? 0;
  
  return BestScore;



}

Future<void> SavegeneralTechScoreandProgress(int score, int BestScore) async {
  

  SharedPreferences prefs = await SharedPreferences.getInstance();
  
  if (score > BestScore) {
    await prefs.setInt('BestScoreGT', score);
   
  }
}


//get and save proile picture path 

Future<String> GetProfilePicPath() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();

  String ProfilePicPath = await prefs.getString('ProfilePicPath')!;
  
  return ProfilePicPath;



}

Future<void> SaveProfilePicPath(String ProfilePicPath) async {
  

  SharedPreferences prefs = await SharedPreferences.getInstance();
  

    await prefs.setString('ProfilePicPath', ProfilePicPath);
   
  
}