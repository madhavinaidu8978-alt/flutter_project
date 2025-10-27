import 'package:flutter/material.dart';
import 'package:food/data/data.dart';

class UploadScreen extends StatelessWidget {
  const UploadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ElevatedButton(
        onPressed: () async {
          await uploadQuestionsToFirebase();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Quiz data uploaded successfully!")),
          );
        },
        child: const Text("Upload Quiz Data"),
      ),
    );
  }
}
