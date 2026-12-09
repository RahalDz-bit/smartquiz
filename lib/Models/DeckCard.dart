import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget DeckCard(String name, int rate, double progress, Image image, context) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      boxShadow: [
        BoxShadow(
          color: Theme.of(context).colorScheme.primary,
          spreadRadius: 0.2,
          blurRadius: 3.5,
        ),
      ],
    ),
    height: 110,
    child: Column(
      children: [
        
        Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondary,
                borderRadius: BorderRadius.circular(5),
              ),
              child: image,
            ),

            Expanded(
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  name,
                  style: TextStyle(fontSize: 24, fontWeight: .bold),
                ),
              ),
            ),

            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.grey[400],
              ),
              child: Padding(
                padding: const EdgeInsets.all(1.0),
                child: Text(
                  "Best: $rate/10",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: .bold,
                    color: Colors.grey[800],
                  ),
                ),
              ),
            ),
          ],
        ),

        SizedBox(height: 17),

       
        LinearProgressIndicator(
          
          value: progress,
          minHeight: 12,
          borderRadius: BorderRadius.circular(10),
          color: Theme.of(context).colorScheme.primary,
        ),
      ],
    ),
  );
}