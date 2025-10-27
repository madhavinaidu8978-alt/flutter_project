import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:food/pages/navBar_category_selectionpage.dart';
import 'package:food/widgets/mybutton.dart';
import 'package:lottie/lottie.dart';

class ResultPage extends StatelessWidget {
  final int score;
  final int totalQuestion;
  const ResultPage({
    super.key,
    required this.score,
    required this.totalQuestion,
  });

  //  Future<void> _updateUserScore() async {
  Future<void> _updateUserScore() async {
    var user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    try {
      var userRef =
          FirebaseFirestore.instance.collection('userData').doc(user.uid);

      await FirebaseFirestore.instance.runTransaction((transaction) async {
        DocumentSnapshot snapshot = await transaction.get(userRef);

        if (!snapshot.exists) {
          throw Exception("User does not exit");
        }

        int previousScore = snapshot['score'] ?? 0;
        int newScore = previousScore + score;
        // int existingScore = snapshot['score'] ?? 0;
        transaction.update(userRef, {'score': newScore});
      });
    } catch (e) {
      print(e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.blueAccent,
        title: Text(""),
        automaticallyImplyLeading: false,
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            children: [
              Stack(
                children: [
                  Lottie.network(
                      "https://lottie.host/cbbeb001-7329-4147-9667-3d495531d799/3lXCxBkj7K.json",
                      width: 100,
                      height: 200,
                      fit: BoxFit.cover),
                  Lottie.network(
                    "https://lottie.host/e632fbb8-d6fa-4233-a504-c5b2b201010f/stnYTfGkc3.json",
                    width: 100,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ],
              ),
              const SizedBox(height: 50),
              Text(
                "Quiz Completed",
                style: TextStyle(
                  color: Colors.blueAccent,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Your Score $score out of $totalQuestion",
                style: TextStyle(fontSize: 22),
              ),
              const SizedBox(height: 30),
              Text(
                "${(score / totalQuestion * 100).toStringAsFixed(2)}%",
                style: TextStyle(fontSize: 22),
              ),
              const SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: MyButton(
                        onTap: () {
                          Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    NavBarCategorySelectionScreen(),
                              ),
                              (route) => false);
                        },
                        buttontext: "Start New Quiz"),
                  ),
                  Expanded(
                    child: MyButton(
                        onTap: () {
                          Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    NavBarCategorySelectionScreen(
                                  initialIndex: 1,
                                ),
                              ),
                              (route) => false);
                        },
                        buttontext: "Your Ranking"),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
