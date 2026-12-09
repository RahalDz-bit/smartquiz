import 'dart:convert';
import 'dart:io';

import 'package:smartquiz/Functions/saveandGetNameandDob.dart';
import 'package:smartquiz/decksPages/AlgorithmsDeckPage.dart';
import 'package:smartquiz/decksPages/GeneralTechPage.dart';
import 'package:smartquiz/pages/Home.dart';
import 'package:smartquiz/pages/WelcomePage.dart';
import 'pages/profile.dart';
import 'package:smartquiz/pages/stats.dart';

import 'decksPages/dart&flutterDeckPage.dart';

import 'package:flutter/material.dart';
import 'package:smartquiz/theme.dart';
import 'pages/Toggle.dart';

void main() async{

  bool logged = false ;

  String username = await GetUsenname() ;
  String dob = await GetDob() ;

  if (username != "" && dob != "") {
    logged = true ;
  }
  runApp(
    MaterialApp(
      home: Toggle(logged: logged,),
      debugShowCheckedModeBanner: false,
      theme: theme,
    ),
  );
  
}

class Main extends StatefulWidget {
  
  new({super.key});

  @override
  State<Main> createState() => _MainState();
}

  List <dynamic> Pages = [Home(), Stats(), Profile()];

  int currentindex  = 0;
class _MainState extends State<Main> {
  

  @override
  
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        toolbarHeight: 95,
        backgroundColor: Theme.of(context).colorScheme.tertiary,
        title: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      
      Row(
        mainAxisAlignment: .spaceBetween,
        children: [
          
           Text(
        'SmartQuiz',
        style: TextStyle(
          fontSize: 39,
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.inversePrimary,
        ),
      ),
      Icon(
          color: theme.colorScheme.inversePrimary,
          size: 40,
          Icons.psychology
          
          )
        ],
      ),
     
      const SizedBox(height: 4),
      Text(
        'Ready to test your knowledge, Rahal?',
        style:  TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.normal,
          color:  Theme.of(context).colorScheme.inversePrimary,
        ),
      ),
    ],
  ),
       
        
      ),

      bottomNavigationBar: BottomNavigationBar(
        
        currentIndex: currentindex,
        onTap:(value) {
          setState(() {
            
            currentindex = value;
          });
          
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home) , label: "Home",),
          BottomNavigationBarItem(icon: Icon(Icons.graphic_eq) , label: "Stats",),
          BottomNavigationBarItem(icon: Icon(Icons.person) , label: "Profile",),
        
        ],
      ),

      body: Pages.elementAt(currentindex), 
      backgroundColor: Theme.of(context).colorScheme.secondary,
    );
  }
}
