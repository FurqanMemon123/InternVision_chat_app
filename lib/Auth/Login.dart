// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:test_app/AppPages.dart/HomePage.dart';
// import 'package:test_app/Auth/Signin.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// String message = "";
// Future<void> loginUser(String email, String password , BuildContext context) async {
//   try {
//     await FirebaseAuth.instance.signInWithEmailAndPassword(
//       email: email.trim(),
//       password: password.trim(),
//     );

//     Get.snackbar(
//       "Success",
//       "Logged in successfully!",
//       backgroundColor: const Color.fromARGB(255, 46, 125, 50), // Green
//       colorText: const Color.fromARGB(255, 255, 255, 255),
//     );
//     Email.text = "";
//     Password.text = "";
//     Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>HomePage()));
//   } on FirebaseAuthException catch (e) {
//      message = e.code;
//     if (e.code == 'user-not-found') {
//       message = "No user found with this email.";

//     } else if (e.code == 'wrong-password') {
//       message = "Incorrect password.";
//     } else {
//       message = e.message ?? "Login failed.";
//     }

//     Get.snackbar(
//       "Error",
//       message,
//       backgroundColor: const Color.fromARGB(255, 198, 40, 40), // Red
//       colorText: const Color.fromARGB(255, 255, 255, 255),
//     );
//   }
// }

// class Login extends StatefulWidget {
//   const Login({super.key});

//   @override
//   State<Login> createState() => _LoginState();
// }

// TextEditingController Email = TextEditingController();
// TextEditingController Password = TextEditingController();

// bool obscureText = true;

// class _LoginState extends State<Login> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Center(
//         child: SingleChildScrollView(
//           // Scroll bhi milega agar screen chhoti ho
//           child: Card(
//             color: const Color.fromRGBO(33, 33, 33, 1),
//             elevation: 8,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//             ),
//             margin: const EdgeInsets.symmetric(horizontal: 20),
//             child: Padding(
//               padding: const EdgeInsets.all(24.0),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   // Title
//                   Text(
//                     "Login",
//                     style: TextStyle(
//                       color: Colors.orange,
//                       fontSize: 40,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const SizedBox(height: 30),

//                   // Email
//                   TextField(
//                     controller: Email,
//                     style: const TextStyle(color: Colors.white),
//                     decoration: InputDecoration(
//                       label: const Text(
//                         "Email",
//                         style: TextStyle(color: Colors.white),
//                       ),
//                       prefixIcon: const Icon(
//                         Icons.email,
//                         color: Colors.white70,
//                       ),
//                       enabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(15),
//                         borderSide: const BorderSide(color: Colors.white70),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(15),
//                         borderSide: const BorderSide(color: Colors.orange),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 20),

//                   // Password
//                   TextField(
//                     controller: Password,
//                     obscureText: obscureText,
//                     style: const TextStyle(color: Colors.white),
//                     decoration: InputDecoration(
//                       label: const Text(
//                         "Password",
//                         style: TextStyle(color: Colors.white),
//                       ),
//                       prefixIcon: const Icon(Icons.lock, color: Colors.white70),
//                       suffixIcon: IconButton(
//                         onPressed: () {
//                           setState(() {
//                             obscureText = !obscureText;
//                           });
//                         },
//                         icon: Icon(
//                           obscureText
//                               ? Icons.visibility_off_outlined
//                               : Icons.visibility_outlined,
//                           color: Colors.white70,
//                         ),
//                       ),
//                       enabledBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(15),
//                         borderSide: const BorderSide(color: Colors.white70),
//                       ),
//                       focusedBorder: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(15),
//                         borderSide: const BorderSide(color: Colors.orange),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 30),

//                   // Button
//                   SizedBox(
//                     width: double.infinity,
//                     child: ElevatedButton(
//                       onPressed: () {
//                         loginUser(Email.text, Password.text,context);
//                       },
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.orange,
//                         foregroundColor: Colors.black,
//                         padding: const EdgeInsets.symmetric(vertical: 14),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(15),
//                         ),
//                       ),
//                       child: const Text(
//                         "Login",
//                         style: TextStyle(fontSize: 20),
//                       ),
//                     ),
//                   ),
//                   Center(
//                     child: Padding(
//                       padding: const EdgeInsets.only(top:20.0),
//                       child: Row(
//                         mainAxisSize:
//                             MainAxisSize.min, // Row ko compact banata hai
//                         mainAxisAlignment:
//                             MainAxisAlignment.center, // Center alignment
//                         children: [
//                           Text(
//                             "Create an account ",
//                             style: TextStyle(color: Colors.orange),
//                           ),
//                           TextButton(
//                             onPressed: () {
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>Signin()));
//                             },
//                             style: TextButton.styleFrom(
//                               padding: EdgeInsets.symmetric(
//                                 horizontal: 4,
//                               ), // Padding kam kar diya
//                               minimumSize:
//                                   Size.zero, // Minimum size remove kar diya
//                               tapTargetSize: MaterialTapTargetSize
//                                   .shrinkWrap, // Touch area kam kar diya
//                             ),
//                             child: Text("Sign In"),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   Text(message),

//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, non_constant_identifier_names, unused_local_variable, avoid_print, use_build_context_synchronously, unused_import

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
// TODO: add flutter_svg package
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:test_app/AppPages.dart/HomePage.dart';
import 'package:test_app/Auth/AuthWrapper.dart';
import 'package:test_app/Auth/Signin.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  // bool loading = false;

  setprefs(data) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool("Login", true);
    prefs.setString("userType", data["Type"]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Sign In", style: TextStyle(color: Colors.white)),
      ),
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  const Text(
                    "Welcome Back",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Sign in with your email and password  \nor continue with social media",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF757575)),
                  ),
                  // const SizedBox(height: 16),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                  SignInForm(),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.2),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Padding(
                      //   padding: const EdgeInsets.symmetric(horizontal: 16),
                      //   child: SocalCard(
                      //     icon: SvgPicture.string(facebookIcon),
                      //     press: () {
                      //       // signInWithFacebook();
                      //     },
                      //   ),
                      // ),
                      // SocalCard(
                      //   icon: SvgPicture.string(twitterIcon),
                      //   press: () {},
                      // ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const NoAccountText(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> setprefs1(Map<String, dynamic> data) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool("Login", true);
      await prefs.setString("userType", data["Type"]);
    } catch (e) {
      print("Error setting preferences: $e");
    }
  }

  final FirebaseAuth _auth = FirebaseAuth.instance;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  User? _user;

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
        Get.snackbar(
          "SignIn",
          "User Signed In Successfully",
          colorText: Colors.white,
          
        );

        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => Wrapper()));
      } else {
        // User does not exist in "Users" collection
        Get.snackbar(
          "Error",
          "User does not exist in Users collection.",
          colorText: Colors.white,
        );
        await FirebaseAuth.instance.signOut(); // Log out the user
      }
    } catch (e) {
      print("Error checking user: $e");
      Get.snackbar(
        "Error",
        "An error occurred while checking user.",
        colorText: Colors.white,
      );
    }
  }

  // ... Other methods remain unchanged ...
}

const authOutlineInputBorder = OutlineInputBorder(
  borderSide: BorderSide(color: Color(0xFF757575)),
  borderRadius: BorderRadius.all(Radius.circular(100)),
);

class SignInForm extends StatefulWidget {
  const SignInForm({super.key});

  @override
  State<SignInForm> createState() => _SignInFormState();
}

class _SignInFormState extends State<SignInForm> {
  TextEditingController Email = TextEditingController();
  TextEditingController Password = TextEditingController();
  final RxMap userData = {}.obs;
  bool _isObsecured = true;

  void togglePasswordVisibility() {
    setState(() {
      _isObsecured = !_isObsecured;
    });
  }

  Future<void> setprefs(Map<String, dynamic> data) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool("Login", true);
      await prefs.setString("userType", data["Type"]);
    } catch (e) {
      print("Error setting preferences: $e");
    }
  }
Future<void> signin() async {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return Center(
        child: LoadingAnimationWidget.staggeredDotsWave(
          color: Color(0xFFFF7643),
          size: 50,
        ),
      );
    },
  );

  try {
    final FirebaseAuth auth = FirebaseAuth.instance;
    UserCredential userCredential = await auth.signInWithEmailAndPassword(
      email: Email.text,
      password: Password.text,
    );
    final user = userCredential.user;

    if (user == null) {
      throw Exception("User not found.");
    }

    // ✅ Check only "Users" collection
    var userDoc = await FirebaseFirestore.instance
        .collection("Users")
        .doc(user.uid)
        .get();

    if (userDoc.exists) {
      var userData = userDoc.data() as Map<String, dynamic>;
      await setprefs(userData); // Save preferences

      // 🔥 Close loading dialog before navigation
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }

      Get.snackbar(
        "SignIn",
        "User Signed In Successfully",
        colorText: Colors.white,
      );

      // ✅ Use GetX navigation instead of Navigator
      Get.offAll(() => HomePage());
    } else {
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
      Get.snackbar(
        "Error",
        "User does not exist in Users collection.",
        colorText: Colors.white,
      );
      await auth.signOut(); // Log out the user
    }
  } catch (e) {
    print(e);
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
    if (e.toString().contains('[firebase_auth/channel-error]')) {
      Get.snackbar("Error", "Fill All Fields",
          colorText: Colors.white, duration: Duration(seconds: 5));
    } else if (e.toString().contains('[firebase_auth/invalid-credential]')) {
      Get.snackbar("Error", "Invalid Email or Password",
          colorText: Colors.white, duration: Duration(seconds: 5));
    } else if (e.toString().contains('[firebase_auth/invalid-email]')) {
      Get.snackbar("Error", "Invalid Email",
          colorText: Colors.white, duration: Duration(seconds: 5));
    } else {
      Get.snackbar("Error", e.toString(),
          colorText: Colors.white, duration: Duration(seconds: 5));
    }
  }
}

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [
          TextFormField(
            keyboardType: TextInputType.emailAddress,
            controller: Email,
            style: TextStyle(color: Colors.white),
            onSaved: (email) {},
            onChanged: (email) {},
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              hintText: "Enter your email",
              hintStyle: TextStyle(color: Colors.white),
              labelText: "Email",
              labelStyle: TextStyle(color: Colors.white),
              floatingLabelBehavior: FloatingLabelBehavior.always,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 16,
              ),
             
              border: authOutlineInputBorder,
              enabledBorder: authOutlineInputBorder,
              focusedBorder: authOutlineInputBorder.copyWith(
                borderSide: const BorderSide(color: Color(0xFFFF7643)),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: TextFormField(
              keyboardType: TextInputType.visiblePassword,
              controller: Password,
              style: TextStyle(color: Colors.white),
              onSaved: (password) {},
              onChanged: (password) {},
              obscureText: _isObsecured,
              decoration: InputDecoration(
                hintText: "Enter your password",
                hintStyle: TextStyle(color: Colors.white),
                labelText: "Password",
                labelStyle: TextStyle(color: Colors.white),
                floatingLabelBehavior: FloatingLabelBehavior.always,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isObsecured ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _isObsecured = !_isObsecured;
                    });
                  },
                ),
                border: authOutlineInputBorder,
                enabledBorder: authOutlineInputBorder,
                focusedBorder: authOutlineInputBorder.copyWith(
                  borderSide: const BorderSide(color: Color(0xFFFF7643)),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              signin();
            },
            style: ElevatedButton.styleFrom(
              elevation: 0,
              backgroundColor: const Color(0xFFFF7643),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 48),
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(16)),
              ),
            ),
            child: const Text("Login"),
          ),
        ],
      ),
    );
  }

  void emailandpassword(BuildContext context) {
    if (Email.text.isEmpty && Password.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Enter Email and Password",
        colorText: Colors.white,
        duration: Duration(seconds: 5),
      );
    } else if (Email.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Enter Email",
        colorText: Colors.white,
        duration: Duration(seconds: 5),
      );
    } else if (Password.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Enter Password",
        colorText: Colors.white,
        duration: Duration(seconds: 5),
      );
    } else {
      signin();
    }
  }

  bool isValidEmail(String email) {
    List<String> validEmail = [
      "@gmail.com",
      "@yahoomail.com",
      "@outlook.com",
      "@hotmail.com",
      "@yahoo.com",
    ];
    return validEmail.any((domain) => email.endsWith(domain));
  }

  bool isValidPassword(String password) {
    RegExp uppercase = RegExp(r'[A-Z]');
    RegExp lowercase = RegExp(r'[a-z]');
    RegExp specialCharacter = RegExp(r'[~!@#%^&*()_+\-=\[\]{}|;:<>,.?\\\/]');
    return password.length >= 8 &&
        password.length <= 16 &&
        uppercase.hasMatch(password) &&
        lowercase.hasMatch(password) &&
        specialCharacter.hasMatch(password);
  }
}

class SocalCard extends StatelessWidget {
  const SocalCard({Key? key, required this.icon, required this.press})
    : super(key: key);

  final Widget icon;
  final VoidCallback press;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: press,
      child: Container(
        padding: const EdgeInsets.all(16),
        height: 56,
        width: 56,
        decoration: const BoxDecoration(
          color: Color(0xFFF5F6F9),
          shape: BoxShape.circle,
        ),
        child: icon,
      ),
    );
  }
}

class NoAccountText extends StatelessWidget {
  const NoAccountText({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Don’t have an account? ",
              style: TextStyle(color: Color(0xFF757575)),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Signin()),
                );
              },
              child: const Text(
                "Sign Up",
                style: TextStyle(color: Color(0xFFFF7643)),
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          ],
        ),
        SizedBox(height: 30),
      ],
    );
  }
}
