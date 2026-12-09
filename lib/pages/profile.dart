import 'package:flutter/material.dart';
import 'package:smartquiz/Functions/getAndsaveFunctions.dart';
import 'package:smartquiz/Functions/saveandGetNameandDob.dart';

class Profile extends StatefulWidget {

  Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {

  String username = "";
  String dob = "";
  String ProfilePicPath = "";

  Future<void> loadinfos() async{
    
      var loaded_username = await GetUsenname();
      var loaded_dob = await GetDob();
      String LoadedProfilePicPath = await GetProfilePicPath();

      setState(() {
          username = loaded_username;
          dob = loaded_dob;
          ProfilePicPath = LoadedProfilePicPath ;
          
      });
   

  }

   @override
  void initState() {
    super.initState();

     loadinfos();

    

  }
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(16),
          elevation: 8,
          shadowColor: Theme.of(context).colorScheme.primary,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundImage:  AssetImage(
                        ProfilePicPath 
                      
                      ),
                    ),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Username",
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          Text(
                            username,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 12),
                          Text(
                            "Date of enroll",
                            style: TextStyle(fontSize: 12, color: Colors.grey),
                          ),
                          Text(
                            dob, 
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Divider(height: 32),
                Text(
                  "SmartQuiz",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
