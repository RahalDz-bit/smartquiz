import 'package:flutter/material.dart';
import 'package:smartquiz/Functions/getAndsaveFunctions.dart';
import 'package:smartquiz/Functions/saveandGetNameandDob.dart';
import 'package:smartquiz/main.dart';

Widget StartButton(TextEditingController UsernameController, TextEditingController DobController,String ProfilePicPath, context) {
  return MaterialButton(
    height: 35,

    color: Theme.of(context).colorScheme.primary,
    onPressed: () async {

      String Username = UsernameController.text;
      String Dob = DobController.text;
      if (Username.isNotEmpty && Dob.isNotEmpty  ) {
        SaveUsernameAndDOB(Username, Dob);
        SaveProfilePicPath(ProfilePicPath);

        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: ((context) => Main())),

          (route) => false,
        );
      }
    },
    child: Text(
      "Start",
      style: TextStyle(fontSize: 26, color: Colors.white, fontWeight: .w500),
    ),
  );
}
