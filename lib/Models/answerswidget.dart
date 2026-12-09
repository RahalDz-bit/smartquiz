import 'package:flutter/material.dart';

Widget Answer(int num, String answer, int correctIndex , bool reveal) {
  Color color = Colors.white;
  Color borderColor = Colors.black;
  if (reveal) {
    if (correctIndex == num -1 ){
      color = Colors.green[200]!;
      borderColor = Colors.green[900]!;
    }
    else {
      color = Colors.red[200]!;
      borderColor = Colors.red[900]!;
    }
     }
  else {
    color = Colors.white;
    borderColor = Colors.black;
    }


  return Container(
    height: 70,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      color: color,
      border: BoxBorder.all(color: borderColor),
    ),
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children:[ Row(
          children: [
            Text("$num.", style: TextStyle(fontSize: 18, fontWeight: .w600 )),
            SizedBox(width: 10,),
            Text(answer, style: TextStyle(fontSize: 18, fontWeight: .w600 )),
            
          ],
        ),]
      ),
    ),
  );
}
