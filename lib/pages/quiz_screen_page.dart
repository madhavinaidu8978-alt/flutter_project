import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:food/pages/result_page.dart';
import 'package:food/widgets/mybutton.dart';

class QuizScreenPage extends StatefulWidget {
  final String categoryName;
  const QuizScreenPage({super.key, required this.categoryName});

  @override
  State<QuizScreenPage> createState() => _QuizScreenPageState();
}

class _QuizScreenPageState extends State<QuizScreenPage> {
  List<Map<String, dynamic>> questions = [];
  int currentIndex = 0, score = 0;
  int? selectedOption;
  bool hasAnswered = false;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchQuestions();
  }

  // to fetch questions from firestore

  Future<void> _fetchQuestions() async {
    try {
      // Fetch Firestore document for the selected category
      var snapshot = await FirebaseFirestore.instance
          .collection("ListOfQuestions")
          .doc(widget.categoryName)
          .get();

      if (snapshot.exists) {
        var data = snapshot.data();
        if (data != null && data.containsKey("questions")) {
          var questionList = data["questions"];

          // ✅ The data is a List, not a Map
          if (questionList is List) {
            List<Map<String, dynamic>> fetchedQuestions = [];

            for (var q in questionList) {
              if (q is Map<String, dynamic>) {
                var optionsMap = q["options"] as Map<String, dynamic>;
                var optionList = optionsMap.entries.toList()
                  ..sort(
                      (a, b) => int.parse(a.key).compareTo(int.parse(b.key)));

                fetchedQuestions.add({
                  "questionText": q["questionText"] ?? "No Question",
                  "options": optionList.map((e) => e.value.toString()).toList(),
                  "correctOptionKey":
                      int.tryParse(q["correctOptionKey"].toString()) ?? 0,
                });
              }
            }

            // ✅ Shuffle and limit
            fetchedQuestions.shuffle(Random());
            if (fetchedQuestions.length > 20) {
              fetchedQuestions = fetchedQuestions.sublist(0, 20);
            }

            setState(() {
              questions = fetchedQuestions;
            });
          }
        }
      }
    } catch (e) {
      debugPrint("Error fetching questions: $e");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  //check the correct answer

  void _checkAnswer(int index) {
    if (hasAnswered) return;

    bool isCorrect = questions[currentIndex]["correctOptionKey"] == index + 1;
    setState(() {
      selectedOption = index;
      hasAnswered = true;
      if (isCorrect) score++;
    });

    // Move to next question after 1 second
    // Future.delayed(const Duration(seconds: 1), () {
    //   if (currentIndex < questions.length - 1) {
    //     setState(() {
    //       currentIndex++;
    //       selectedOption = null;
    //       hasAnswered = false;
    //     });
    //   } else {
    //     _showResultDialog();
    //   }
    // });
  }

  //for next question
  Future<void> _nextQuestion() async {
    if (currentIndex < questions.length - 1) {
      setState(() {
        currentIndex++;
        selectedOption = null;
        hasAnswered = false;
      });
    } else {
      await _updateUserScore();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => ResultPage(
            score: score,
            totalQuestion: questions.length,
          ),
        ),
      );
    }
  }

  // Future<void> _updateUserScore() async {
  //   var user = FirebaseAuth.instance.currentUser;
  //   if (user == null) return;
  //   try {
  //     var userRef =
  //         FirebaseFirestore.instance.collection('userData').doc(user.uid);
  //     await FirebaseFirestore.instance.runTransaction((transaction) async {
  //       var snapshot = await transaction.get(userRef);
  //       if (!snapshot.exists) return;
  //       int previousScore = snapshot.get('score') ?? 0;
  //       int newScore = previousScore + score;
  //       transaction.update(userRef, {'score': newScore});
  //     });
  //   } catch (e) {
  //     debugPrint("Error updating user score: $e");
  //   }
  // }

  Future<void> _updateUserScore() async {
    var user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      var userRef =
          FirebaseFirestore.instance.collection('userData').doc(user.uid);

      await FirebaseFirestore.instance.runTransaction((transaction) async {
        var snapshot = await transaction.get(userRef);

        if (!snapshot.exists) {
          // 👇 Create new document if it doesn't exist
          transaction.set(userRef, {
            'uid': user.uid,
            'name': user.displayName ?? 'Unknown User',
            // 'email': user.email ?? '',
            //'category': widget.categoryName,
            'score': score,
            //'createdAt': FieldValue.serverTimestamp(),
          });
        } else {
          // 👇 Update existing document
          int previousScore = snapshot.data()?['score'] ?? 0;
          int newScore = previousScore + score;

          transaction.update(userRef, {
            'score': newScore,
            //'lastCategory': widget.categoryName,
            //'lastUpdated': FieldValue.serverTimestamp(),
          });
        }
      });

      // Show success popup
      //_showResultDialog();
    } catch (e) {
      debugPrint("🔥 Error updating user score: $e");
    }
  }

  // void _showResultDialog() {
  //   showDialog(
  //     context: context,
  //     builder: (_) => AlertDialog(
  //       title: const Text("Quiz Completed 🎉"),
  //       content: Text("Your Score: $score / ${questions.length}"),
  //       actions: [
  //         TextButton(
  //           onPressed: () {
  //             Navigator.pop(context);
  //             Navigator.pop(context);
  //           },
  //           child: const Text("OK"),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (questions.isEmpty) {
      return Scaffold(
        appBar: _buildAppBar(),
        body: const Center(
          child: Text("No Questions Available"),
        ),
      );
    }

    return Scaffold(
      appBar: _buildAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            LinearProgressIndicator(
              value: (currentIndex + 1) / questions.length,
              backgroundColor: Colors.grey,
              color: Colors.blueAccent,
              minHeight: 8,
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Text(
                questions[currentIndex]['questionText'],
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.separated(
                itemCount: questions[currentIndex]['options'].length,
                separatorBuilder: (_, __) => const SizedBox(height: 15),
                itemBuilder: (context, index) => _buildOption(
                    index, questions[currentIndex]['options'][index]),
              ),
            ),
            //conditionally render the next/finish button
            if (hasAnswered)
              MyButton(
                  onTap: _nextQuestion,
                  buttontext:
                      currentIndex == questions.length - 1 ? "Finish" : "Next"),
            SizedBox(height: 200),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(int index, String text) {
    bool isCorrect = questions[currentIndex]['correctOptionKey'] == index + 1;
    bool isSelected = selectedOption == index;

    Color bgColor = hasAnswered
        ? (isCorrect ? Colors.green : (isSelected ? Colors.red : Colors.white))
        : Colors.white;

    Color textColor =
        hasAnswered && (isCorrect || isSelected) ? Colors.white : Colors.black;

    return InkWell(
      onTap: () => _checkAnswer(index),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 16,
            color: textColor,
          ),
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      foregroundColor: Colors.white,
      title: Text(
        "${widget.categoryName} (${currentIndex + 1}/${questions.length})",
      ),
      centerTitle: true,
      backgroundColor: Colors.blueAccent,
    );
  }
}
