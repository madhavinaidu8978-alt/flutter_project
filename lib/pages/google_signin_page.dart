// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:google_sign_in/google_sign_in.dart';
// import 'quiz_category_page.dart'; // Import your QuizCategoryPage

// class GoogleSignInDemo extends StatefulWidget {
//   @override
//   _GoogleSignInDemoState createState() => _GoogleSignInDemoState();
// }

// class _GoogleSignInDemoState extends State<GoogleSignInDemo> {
//   final FirebaseAuth _auth = FirebaseAuth.instance;
//   final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email']);

//   User? user;

//   Future<void> signInWithGoogle() async {
//     try {
//       final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
//       if (googleUser == null) return; // user cancelled

//       final GoogleSignInAuthentication googleAuth =
//           await googleUser.authentication;

//       final credential = GoogleAuthProvider.credential(
//         accessToken: googleAuth.accessToken,
//         idToken: googleAuth.idToken,
//       );

//       final UserCredential userCredential =
//           await _auth.signInWithCredential(credential);

//       setState(() {
//         user = userCredential.user;
//       });
//     } catch (e) {
//       print("Google sign-in failed: $e");
//       ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Google sign-in failed. Check SHA-1")));
//     }
//   }

//   Future<void> signOut() async {
//     await _googleSignIn.signOut();
//     await _auth.signOut();
//     setState(() {
//       user = null;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Google Login")),
//       body: Column(
//         children: [
//           // Profile info at the top
//           if (user != null)
//             Container(
//               color: Colors.blue[50],
//               padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
//               child: Row(
//                 children: [
//                   CircleAvatar(
//                     backgroundImage: NetworkImage(user!.photoURL ?? ''),
//                     radius: 30,
//                   ),
//                   SizedBox(width: 16),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           user!.displayName ?? 'No Name',
//                           style: TextStyle(
//                               fontSize: 18, fontWeight: FontWeight.bold),
//                         ),
//                         SizedBox(height: 4),
//                         Text(user!.email ?? 'No Email'),
//                       ],
//                     ),
//                   ),
//                   IconButton(
//                     icon: Icon(Icons.logout),
//                     onPressed: signOut,
//                   ),
//                 ],
//               ),
//             )
//           else
//             Padding(
//               padding: const EdgeInsets.all(20.0),
//               child: ElevatedButton(
//                 onPressed: signInWithGoogle,
//                 child: Text("Sign in with Google"),
//               ),
//             ),

//           // QuizCategoryPage content below profile
//           Expanded(
//             child:
//                 QuizCategoryPage(), // Replace with your actual QuizCategoryPage widget
//           ),
//         ],
//       ),
//     );
//   }
// }
