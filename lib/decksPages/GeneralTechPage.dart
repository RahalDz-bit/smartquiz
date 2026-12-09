import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:smartquiz/Models/answerswidget.dart';

import 'package:flutter/material.dart';
import 'package:smartquiz/Models/explanationContainer.dart';
import 'package:smartquiz/Functions/getAndsaveFunctions.dart';
import 'package:smartquiz/pages/endPage.dart';

class Generaltechpage extends StatefulWidget {
  const new({super.key});

  @override
  State<Generaltechpage> createState() => _GeneraltechpageState();
}

class _GeneraltechpageState extends State<Generaltechpage> {

  int qestionIndex = 0;

  bool isLoading = true;
  List<dynamic> qa_GeneralTech = [];

  bool reveal = false;
  int correctIndex = 0;
  int score = 0;
  String buttonText = "Next Question";

  void get_generalTechQA() async {
    String jsonQuestions = await rootBundle.loadString("assets/questions.json");
    List<dynamic> qa = jsonDecode(jsonQuestions);

    List<dynamic> filteredQuestions = qa.where((question) {
      return question["deck"] == "General Tech";
    }).toList();
    setState(() {
      isLoading = false;
      qa_GeneralTech = filteredQuestions;
      correctIndex = qa_GeneralTech[0]["correctIndex"];
    });
  }

  void addScore() {
    if (!reveal) {
      setState(() {
        score += 1;
        
      });
    }
  }

  void nextquestion() {
    setState(() {
      qestionIndex += 1;
      if(qestionIndex == 9){
        buttonText = "Done";
      }
      if (qestionIndex > 9){
        int bestscore = 0;
        GetgeneralTechScoreandProgress(bestscore);
        SavegeneralTechScoreandProgress(score, bestscore);
  
        Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => Endpage(score: score,)),
        (route) => false,
      );
      }
      
      correctIndex = qa_GeneralTech[qestionIndex]["correctIndex"];
      reveal = false;
    });
  }

  @override
  void initState() {
    super.initState();
    get_generalTechQA();
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (qa_GeneralTech.isEmpty) {
      return Scaffold(
        body: Center(
          child: Text(
            "THERE IS NO DATA !!",
            style: TextStyle(fontSize: 20, fontWeight: .w600),
          ),
        ),
      );
    }

    return Scaffold(
      body: Container(
        margin: EdgeInsets.symmetric(horizontal: 19, vertical: 15),
        child: ListView(
          children: [
            Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.cancel_outlined,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        'Question ${qestionIndex + 1} of 10',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),

                    Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(3.0),
                        child: Text(
                          "Score: $score",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 18),

                LinearProgressIndicator(
                  value: (qestionIndex + 1) / 10,
                  minHeight: 17,
                  borderRadius: BorderRadius.circular(10),
                  color: Theme.of(context).colorScheme.primary,
                ),

                SizedBox(height: 18),

                Text(
                  qa_GeneralTech[qestionIndex]["prompt"],
                  style: TextStyle(fontSize: 32, fontWeight: .bold),
                ),
              ],
            ),

            SizedBox(height: 18),

            //option 1
            GestureDetector(
              onTap: () {
                if (correctIndex == 0) {
                  addScore();
                }
                setState(() {
                  reveal = true;
                });
              },
              child: Answer(
                1,
                qa_GeneralTech[qestionIndex]["options"][0],
                correctIndex,
                reveal,
              ),
            ),

            SizedBox(height: 16),

            //option 2
            GestureDetector(
              onTap: () {
                if (correctIndex == 1) {
                  addScore();
                }
                setState(() {
                  reveal = true;
                });
              },
              child: Answer(
                2,
                qa_GeneralTech[qestionIndex]["options"][1],
                correctIndex,
                reveal,
              ),
            ),

            SizedBox(height: 16),

            //option 3
            GestureDetector(
              onTap: () {
                if (correctIndex == 2) {
                  addScore();
                }
                setState(() {
                  reveal = true;
                });
              },
              child: Answer(
                3,
                qa_GeneralTech[qestionIndex]["options"][2],
                correctIndex,
                reveal,
              ),
            ),

            SizedBox(height: 16),

            //Option 4
            GestureDetector(
              onTap: () {
                if (correctIndex == 3) {
                  addScore();
                }
                setState(() {
                  reveal = true;
                });
              },
              child: Answer(
                4,
                qa_GeneralTech[qestionIndex]["options"][3],
                correctIndex,
                reveal,
              ),
            ),

              
            SizedBox(height: 18),
            //explanation
            Explanation(reveal, qa_GeneralTech[qestionIndex]["explanation"], context),

            SizedBox(height: 18),

            MaterialButton(
              height: 35,

              color: Theme.of(context).colorScheme.primary,
              onPressed: () {
                nextquestion();
                
               
              },
              child: Text(
                buttonText,
                style: TextStyle(
                  fontSize: 26,
                  color: Colors.white,
                  fontWeight: .w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
