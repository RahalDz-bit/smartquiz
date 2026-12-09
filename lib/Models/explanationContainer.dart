import 'package:flutter/material.dart';

Widget Explanation (bool reveal, String explanation,context) {

  if (reveal == false) {
    return  Container();
  }
  else {
    return Container(
              decoration: BoxDecoration(
                border: Border(
                  left: BorderSide(
                    width: 8,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                borderRadius: BorderRadius.circular(10),
                color: Colors.white,
                
              ),
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text("Explanation", style: TextStyle(fontSize: 18, fontWeight: .w800)),
                    Text(explanation)  ,
                  ],
                ),
              ),
            );
  }
}