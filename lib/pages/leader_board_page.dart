import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class LeaderBoardPage extends StatelessWidget {
  const LeaderBoardPage({super.key});

  Stream<List<Map<String, dynamic>>> getLeaderbordData() {
    return FirebaseFirestore.instance
        .collection('userData')
        .orderBy('score', descending: true)
        .snapshots()
        .map((snapshots) => snapshots.docs.map((doc) => doc.data()).toList());
  }

// now we have to add the more users and lets see how it looks
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: StreamBuilder(
        stream: getLeaderbordData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          // if (snapshot.hasError) {
          //   return const Center(child: Text('Error fetching data'));
          // }
          final users = snapshot.data!;
          if (users.isEmpty) {
            return Center(
              child: Text('No users found'),
            );
          }
          final topThree = users.take(3).toList();
          final remainingUsers = users.skip(3).toList();
          return Column(
            children: [
              // top 3 user
              Stack(
                children: [
                  Image.asset(
                    "assets/leaderboard.png",
                    width: double.infinity,
                    height: 450,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    top: 70,
                    right: 150,
                    left: 150,
                    child: Text(
                      "LeaderBoardPage",
                      style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                    ),
                  ),
                  if (topThree.isNotEmpty)
                    Positioned(
                      top: 175,
                      right: 50,
                      left: 50,
                      child: _buildTopUser(topThree[0], 1, context),
                    ),
                  if (topThree.length >= 2)
                    Positioned(
                      top: 240,
                      // right: 50,
                      left: 50,
                      child: _buildTopUser(topThree[1], 2, context),
                    ),
                  if (topThree.length >= 3)
                    Positioned(
                      top: 240,
                      right: 50,
                      //left: 50,
                      child: _buildTopUser(topThree[2], 3, context),
                    ),
                ],
              ),
// remaining users List
              Expanded(
                child: ListView.builder(
                    itemCount: remainingUsers.length,
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      final user = remainingUsers[index];
                      final rank = index + 4; // since we skipped first 3
                      return _buildRegularUser(user, rank, context);
                    }),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildTopUser(
      Map<String, dynamic> user, int rank, BuildContext context) {
    return Container(
      child: Column(
        children: [
          CircleAvatar(
            radius: rank == 1 ? 40 : 30,
            backgroundImage: user['photoBase64'] != null
                ? MemoryImage(base64Decode(user['photoBase64']))
                : null,
            child: user['photoBase64'] == null
                ? Icon(Icons.person, size: 30)
                : null,
          ),
          SizedBox(
            height: 10,
          ),
          // for name
          Center(
            child: rank == 1
                ? Text(
                    user['name'],
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                : Text(
                    getShortName(
                      user['name'],
                    ),
                    maxLines: 1,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            height: 30,
            width: 90,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  Icons.thumb_up,
                  color: Colors.yellow,
                  size: 16,
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  "${user['score'] * 102}",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildRegularUser(
      Map<String, dynamic> user, int rank, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Row(
        children: [
          // Rank Number
          Text('$rank',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey)),
          SizedBox(width: 16.0),

          CircleAvatar(
            radius: 25,
            backgroundImage: user['photoBase64'] != null
                ? MemoryImage(base64Decode(user['photoBase64']))
                : null,
            child: user['photoBase64'] == null
                ? Icon(Icons.person, size: 20)
                : null,
          ),
          SizedBox(width: 16.0),

          Text(user['name'],
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const Spacer(),
          Container(
            height: 30,
            width: 90,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  Icons.thumb_up,
                  color: Colors.yellow,
                  size: 16,
                ),
                SizedBox(
                  width: 5,
                ),
                Text(
                  "${user['score'] * 101}",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String getShortName(String name) {
    return name.length > 7 ? name.substring(0, 7) : name;
  }
}
