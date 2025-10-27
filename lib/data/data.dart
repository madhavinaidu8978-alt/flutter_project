import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> uploadQuestionsForAField(String field, dynamic data) async {
  await FirebaseFirestore.instance
      .collection('ListOfQuestions')
      .doc(field)
      .set(data);
}

Future<void> uploadQuestionsToFirebase() async {
  final data = {
    "Flutter": {
      "title": "Flutter",
      "image_url":
          "https://itslink.com/wp-content/uploads/2020/03/flutter-app-featured.png",
      "questions": [
        {
          "correctOptionKey": "1",
          "options": {"1": "number", "2": "int", "3": "String", "4": "bool"},
          "questionText":
              "Which of the following is NOT a valid Dart data type?"
        },
        {
          "correctOptionKey": "3",
          "options": {
            "1": "StatelessWidget",
            "2": "StatefulWidget",
            "3": "ControllerWidget",
            "4": "InheritedWidget"
          },
          "questionText": "Which of the following is NOT a Flutter widget type?"
        },
        {
          "correctOptionKey": "2",
          "options": {
            "1": "hot restart",
            "2": "hot reload",
            "3": "cold restart",
            "4": "full restart"
          },
          "questionText":
              "Which Flutter feature allows you to quickly see code changes without restarting the app?"
        },
        {
          "correctOptionKey": "4",
          "options": {
            "1": "pubspec.yaml",
            "2": "main.dart",
            "3": "AndroidManifest.xml",
            "4": "index.html"
          },
          "questionText": "Which file is NOT used in a Flutter mobile project?"
        },
        {
          "correctOptionKey": "1",
          "options": {
            "1": "setState()",
            "2": "updateUI()",
            "3": "changeState()",
            "4": "rebuild()"
          },
          "questionText":
              "Which method is used to update the UI in a StatefulWidget?"
        },
      ]
    },
    "Dart": {
      "title": "Dart",
      "image_url":
          "https://miro.medium.com/v2/resize:fit:1200/1*qYBnVkpawuO_ZqgW7M0MyA.png",
      "questions": [
        {
          "correctOptionKey": "1",
          "options": {"1": "var", "2": "dim", "3": "auto", "4": "def"},
          "questionText": "Which keyword is used to declare a variable in Dart?"
        },
        {
          "correctOptionKey": "2",
          "options": {"1": "List", "2": "Map", "3": "Array", "4": "Collection"},
          "questionText": "Which data type in Dart stores key-value pairs?"
        },
        {
          "correctOptionKey": "3",
          "options": {"1": "void", "2": "int", "3": "dynamic", "4": "final"},
          "questionText": "Which Dart type can hold any kind of value?"
        },
        {
          "correctOptionKey": "4",
          "options": {
            "1": "extend",
            "2": "super",
            "3": "inherits",
            "4": "extends"
          },
          "questionText": "Which keyword is used for inheritance in Dart?"
        },
        {
          "correctOptionKey": "1",
          "options": {
            "1": "final",
            "2": "constant",
            "3": "immutable",
            "4": "static"
          },
          "questionText":
              "Which keyword defines a variable that can be set only once?"
        },
      ]
    },
    "Java": {
      "title": "Java",
      "image_url":
          "https://upload.wikimedia.org/wikipedia/en/3/30/Java_programming_language_logo.svg",
      "questions": [
        {
          "correctOptionKey": "3",
          "options": {
            "1": "class",
            "2": "struct",
            "3": "interface",
            "4": "object"
          },
          "questionText":
              "Which keyword is used to define an interface in Java?"
        },
        {
          "correctOptionKey": "2",
          "options": {
            "1": "delete",
            "2": "finalize()",
            "3": "destroy()",
            "4": "dispose()"
          },
          "questionText":
              "Which method is called just before an object is garbage collected?"
        },
        {
          "correctOptionKey": "1",
          "options": {
            "1": "extends",
            "2": "inherits",
            "3": "super",
            "4": "base"
          },
          "questionText": "Which keyword is used for inheritance in Java?"
        },
        {
          "correctOptionKey": "4",
          "options": {
            "1": "public",
            "2": "private",
            "3": "static",
            "4": "protected"
          },
          "questionText":
              "Which access modifier allows visibility within the same package and subclasses?"
        },
        {
          "correctOptionKey": "3",
          "options": {"1": "JVM", "2": "JRE", "3": "JDK", "4": "JAR"},
          "questionText":
              "Which Java component includes compiler and tools for development?"
        },
      ]
    },
    "Firebase": {
      "title": "Firebase",
      "image_url": "https://firebase.google.com/images/social.png",
      "questions": [
        {
          "correctOptionKey": "2",
          "options": {
            "1": "MySQL",
            "2": "Firestore",
            "3": "SQLite",
            "4": "PostgreSQL"
          },
          "questionText":
              "Which database service is used in Firebase for NoSQL data storage?"
        },
        {
          "correctOptionKey": "1",
          "options": {
            "1": "Authentication",
            "2": "Messaging",
            "3": "Analytics",
            "4": "Storage"
          },
          "questionText":
              "Which Firebase service allows user sign-in using email or Google?"
        },
        {
          "correctOptionKey": "3",
          "options": {
            "1": "Flutter DB",
            "2": "Firebase Core",
            "3": "Realtime Database",
            "4": "Firestore Pro"
          },
          "questionText": "Which Firebase database syncs data in real-time?"
        },
        {
          "correctOptionKey": "4",
          "options": {
            "1": "Firestore",
            "2": "Storage",
            "3": "RemoteConfig",
            "4": "Crashlytics"
          },
          "questionText":
              "Which Firebase service helps track and report app crashes?"
        },
        {
          "correctOptionKey": "2",
          "options": {
            "1": "Firebase",
            "2": "Google Cloud",
            "3": "AWS",
            "4": "Heroku"
          },
          "questionText": "Firebase is built on top of which platform?"
        },
      ]
    },
    "Aptitude": {
      "title": "Aptitude",
      "image_url": "https://cdn-icons-png.flaticon.com/512/2103/2103665.png",
      "questions": [
        {
          "correctOptionKey": "3",
          "options": {"1": "4", "2": "6", "3": "8", "4": "10"},
          "questionText": "If 2x + 4 = 12, what is x?"
        },
        {
          "correctOptionKey": "1",
          "options": {"1": "80", "2": "60", "3": "40", "4": "100"},
          "questionText":
              "A train moves at 40 km/h. How far will it go in 2 hours?"
        },
        {
          "correctOptionKey": "2",
          "options": {"1": "25%", "2": "20%", "3": "15%", "4": "10%"},
          "questionText":
              "If a shirt costs ₹400 and is sold for ₹480, what is the profit percentage?"
        },
        {
          "correctOptionKey": "4",
          "options": {"1": "16", "2": "20", "3": "24", "4": "28"},
          "questionText": "Find the next number in the series: 4, 8, 12, 16, ?"
        },
      ]
    },
    "Reasoning": {
      "title": "Reasoning",
      "image_url": "https://cdn-icons-png.flaticon.com/512/1903/1903162.png",
      "questions": [
        {
          "correctOptionKey": "2",
          "options": {"1": "Pen", "2": "Book", "3": "Pencil", "4": "Eraser"},
          "questionText": "Which of the following is different from the others?"
        },
        {
          "correctOptionKey": "3",
          "options": {"1": "Dog", "2": "Cat", "3": "Lion", "4": "Cow"},
          "questionText": "Find the odd one out."
        },
        {
          "correctOptionKey": "1",
          "options": {
            "1": "A is B’s mother",
            "2": "A is B’s daughter",
            "3": "A is B’s son",
            "4": "A is B’s father"
          },
          "questionText":
              "If A is the mother of B, which of the following statements is true?"
        },
        {
          "correctOptionKey": "4",
          "options": {"1": "27", "2": "81", "3": "64", "4": "125"},
          "questionText": "Which of the following is the cube of 5?"
        },
      ]
    },
  };

  for (final sector in data.entries) {
    await uploadQuestionsForAField(sector.key, sector.value);
  }
}
