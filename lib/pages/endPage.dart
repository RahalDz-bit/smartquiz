import 'package:flutter/material.dart';
import 'package:smartquiz/main.dart';


class Endpage extends StatelessWidget {
  int score;
  Endpage({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Icon(Icons.done,color: Theme.of(context).colorScheme.primary, size: 90,),
            SizedBox(height: 20,),
            Text(
              "Deck Complete!",
              style: TextStyle(fontSize: 35, fontWeight: .bold),
            ),
            SizedBox(height: 23),

            Stack(
              children: [
                Container(
                  width: 220,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    border: Border.all(
                      color: Theme.of(context).colorScheme.primary,
                      width: 5,
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: Center(
                    child: Container(
                      width: 180,
                      height: 160,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Center(
                        child: Text(
                          "$score/10 ",
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontSize: 38,
                            fontWeight: .bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 43),

            MaterialButton(
              color: Theme.of(context).colorScheme.primary,

              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Main(),
                  ),
                  (route) => false,
                );
              },
              child: Text(
                "Back To Decks",
                style: TextStyle(fontSize: 25, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
