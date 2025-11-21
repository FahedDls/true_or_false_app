import 'package:flutter/material.dart';

import 'question_bank.dart';

import 'package:rflutter_alert/rflutter_alert.dart';

QuestBank questBank = QuestBank();

void main() {
  runApp(ExamApp());
}

class ExamApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey[300],
        appBar: AppBar(backgroundColor: Colors.grey, title: Text('Exam')),
        body: Padding(padding: const EdgeInsets.all(15.0), child: ExamPage()),
      ),
    );
  }
}

class ExamPage extends StatefulWidget {
  const ExamPage({super.key});

  @override
  State<ExamPage> createState() => _ExamPageState();
}

class _ExamPageState extends State<ExamPage> {
  List<Widget> answerResult = [];
  int rightAnswer = 0;
  int maxQuestNum = questBank.maxNumOfQuest();
  void chechAnswer(bool whatUserPicked) {
    bool corranswer = questBank.getQuestQuestAnswer();
    setState(() {
      if (whatUserPicked == corranswer) {
        rightAnswer++;
        answerResult.add(
          Padding(
            padding: const EdgeInsets.all(4.0),
            child: Icon(Icons.thumb_up, color: Colors.green),
          ),
        );
      } else {
        answerResult.add(
          Padding(
            padding: const EdgeInsets.all(4.0),
            child: Icon(Icons.thumb_down, color: Colors.red),
          ),
        );
      }
      //

      if (questBank.isFinished() == true) {
        Alert(
          context: context,
          title: 'Exam is finished',
          desc: 'You have answered $rightAnswer right answers of $maxQuestNum',
          buttons: [
            DialogButton(
              onPressed: () => Navigator.pop(context),
              width: 120,
              child: Text('Start again'),
            ),
          ],
        ).show();

        questBank.reset();
        answerResult = [];
        rightAnswer = 0;
      } else {
        questBank.nextQuest();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(children: answerResult),
        Expanded(
          flex: 5,
          child: Column(
            children: [
              Image.asset(questBank.getQuestQuestImage()),
              SizedBox(height: 20),
              Text(
                questBank.getQuestQuestText(),
                style: TextStyle(fontSize: 24),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: FloatingActionButton(
              backgroundColor: Colors.lightGreen,
              child: Text(
                'True',
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
              onPressed: () {
                chechAnswer(true);
              },
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: FloatingActionButton(
              backgroundColor: Colors.redAccent,
              child: Text(
                'False',
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
              onPressed: () {
                chechAnswer(false);
              },
            ),
          ),
        ),
      ],
    );
  }
}
