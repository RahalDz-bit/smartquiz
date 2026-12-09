import 'package:flutter/material.dart';
import 'package:smartquiz/Models/DeckCard.dart';
import 'package:smartquiz/decksPages/AlgorithmsDeckPage.dart';
import 'package:smartquiz/decksPages/GeneralTechPage.dart';
import 'package:smartquiz/decksPages/dart&flutterDeckPage.dart';

import 'package:smartquiz/Functions/getAndsaveFunctions.dart';

class Home extends StatefulWidget {
  const new({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  // dart and flutter
  int DartandFlutterBestScore = 0;
  double DartandFlutterProgress = 0.0;

  // algorithm
  int AlgorithmBestScore = 0;
  double AlgorithmProgress = 0.0;

  // general tech
  int GeneralTechBestScore = 0;
  double GeneralTechProgress = 0.0;

  Future<void> load() async {
    var bestScoreDF = await GetDartandFlutterScoreandProgress(
      DartandFlutterBestScore,
    );
    var bestScoreALG = await GetalgorithmScoreandProgress(AlgorithmBestScore);
    var bestScoreGT = await GetgeneralTechScoreandProgress(
      GeneralTechBestScore,
    );
    setState(() {
      DartandFlutterBestScore = bestScoreDF;
      DartandFlutterProgress = bestScoreDF / 10;
      AlgorithmBestScore = bestScoreALG;
      AlgorithmProgress = bestScoreALG / 10;
      GeneralTechBestScore = bestScoreGT;
      GeneralTechProgress = bestScoreGT / 10;
    });
  }

  @override
  void initState() {
    super.initState();

    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 15.0, top: 8),
            child: Text(
              "Choose a Deck",
              style: TextStyle(fontSize: 32, fontWeight: .bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: Text(
              "My Decks",
              style: TextStyle(fontSize: 18, fontWeight: .bold),
            ),
          ),

          SizedBox(height: 14),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              children: [
                Stack(
                  children: [
                    DeckCard(
                      "Dart and Flutter",
                      DartandFlutterBestScore,
                      DartandFlutterProgress,
                      Image.asset("assets/icon_flutter.png"),
                      context,
                    ),
                    Positioned.fill(
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(5),
                          splashColor: Colors.black12,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Dartflutterdeckpage(),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 26),
                Stack(
                  children: [
                    DeckCard(
                      "Algorithms",
                      AlgorithmBestScore,
                      AlgorithmProgress,
                      Image.asset("assets/icon_algorithm.png"),
                      context,
                    ),
                    Positioned.fill(
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(
                            5,
                          ), // same as the card
                          splashColor: Colors.black12,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Algorithmsdeckpage(),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 26),
                Stack(
                  children: [
                    DeckCard(
                      "General Tech",
                      GeneralTechBestScore,
                      GeneralTechProgress,
                      Image.asset("assets/icon_chip.png"),
                      context,
                    ),
                    Positioned.fill(
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(5),
                          splashColor: Colors.black12,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Generaltechpage(),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
