import 'package:flutter/material.dart';
import 'package:smartquiz/Functions/getAndsaveFunctions.dart';

class Stats extends StatefulWidget {
  const new({super.key});

  @override
  State<Stats> createState() => _StatsState();
}

class _StatsState extends State<Stats> {
  int scoreInit = 0;
  double DFprogress = 0.0;
  double ALGprogress = 0.0;
  double GTprogress = 0.0;

  double progressForAll = 0.0;

  void loadProgress() async {
    DFprogress = await GetDartandFlutterScoreandProgress(scoreInit) / 10;
    ALGprogress = await GetalgorithmScoreandProgress(scoreInit) / 10;
    GTprogress = await GetgeneralTechScoreandProgress(scoreInit) / 10;
    setState(() {
      progressForAll = (DFprogress + ALGprogress + GTprogress) / 3;
    });
  }

  @override
  void initState() {
    super.initState();

    loadProgress();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [
            CircularProgressIndicator(
              value: progressForAll,
              color: Theme.of(context).colorScheme.primary,
              strokeWidth: 12,
              
            ),
            
            SizedBox(height: 23,),
            Text(
              "Total Progress : ${(progressForAll * 100).toStringAsFixed(2)}%",
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontSize: 23,
                fontWeight: .w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
