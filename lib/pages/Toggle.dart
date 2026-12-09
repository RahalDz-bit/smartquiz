

import 'package:flutter/material.dart';
import 'package:smartquiz/main.dart';
import 'package:smartquiz/pages/WelcomePage.dart';

class Toggle extends StatelessWidget {
  final bool logged ;
  new({super.key, required this.logged });

  @override
  Widget build(BuildContext context) {
    if (logged == true) {
      return Main();
    }
    else {
      return WelcomePage() ;
    }
  }
}