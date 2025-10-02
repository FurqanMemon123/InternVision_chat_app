

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_app/AppPages.dart/HomePage.dart';
import 'package:test_app/Auth/Login.dart';

class Wrapper extends StatefulWidget {
  const Wrapper({super.key});

  @override
  State<Wrapper> createState() => _WrapperState();
}

class _WrapperState extends State<Wrapper> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            // Show a loading indicator while waiting for auth state
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasData) {
            User? user = snapshot.data;
            return FutureBuilder<void>(
              future: checkUser(user!),
              builder: (context, futureSnapshot) {
                if (futureSnapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else {
                  return Container(); // Placeholder while user type is being checked
                }
              },
            );
          } else {
            // User is not logged in
            return Login();
          }
        },
      ),
    );
  }

  Future<void> setprefs(Map<String, dynamic> data) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool("Login", true);
      await prefs.setString("Type", data["Type"]);
    } catch (e) {
      print("Error setting preferences: $e");
    }
  }

  Future<void> checkUser(User user) async {
try {
  // Check if user exists in "Users" collection
  var userDoc = await FirebaseFirestore.instance
      .collection("Users")
      .doc(user.uid)
      .get();

  if (userDoc.exists) {
    // User is a regular user
    var userData = userDoc.data() as Map<String, dynamic>;
    await setprefs(userData); // Save preferences
    Get.snackbar("SignIn", "User Signed In Successfully",
        colorText: Colors.white);
    Get.offAll(HomePage());
  } else {
    // User does not exist in "Users" collection
    Get.snackbar("Error", "User does not exist in Users collection.",
        colorText: Colors.white);
    await FirebaseAuth.instance.signOut(); // Log out the user
  }
} catch (e) {
  print("Error checking user: $e");
  Get.snackbar("Error", "An error occurred while checking user.",
      colorText: Colors.white);
}

  }
}