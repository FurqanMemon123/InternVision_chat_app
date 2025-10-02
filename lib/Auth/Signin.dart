// import 'package:flutter/material.dart';
// import 'package:get/route_manager.dart';
// import 'package:test_app/Auth/Login.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:get/get.dart';

// Future<void> createUser(
//   String email,
//   String password,
//   BuildContext context,
// ) async {
//   try {
//     await FirebaseAuth.instance.createUserWithEmailAndPassword(
//       email: email.trim(),
//       password: password.trim(),
//     );

// Get.snackbar(
//   "Success",
//   "User created successfully!",
//   backgroundColor: Colors.green,
//   colorText: Colors.white,
//   snackPosition: SnackPosition.BOTTOM, // 👈 ye add karo
// );
//     Email.text = "";
//     Password.text = "";
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (context) => Login()),
//     );
//   } on FirebaseAuthException catch (e) {
//     String message = "";
//     print(e.code);

//     if (e.code == 'email-already-in-use') {
//       message = "The account already exists for that email.";
//     } else if (e.code == 'weak-password') {
//       message = "Password is too weak.";
//     } else {
//       message = e.message ?? "An error occurred";
//     }

//     Get.snackbar(
//       "Error",
//       message,
//       backgroundColor: Colors.red,
//       colorText: Colors.white,
//     );
//   }
// }

// class Signin extends StatefulWidget {
//   const Signin({super.key});

//   @override
//   State<Signin> createState() => _SigninState();
// }

// TextEditingController Email = TextEditingController();
// TextEditingController Password = TextEditingController();

// bool obscureText = true;

// class _SigninState extends State<Signin> {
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
//                     "Sign In",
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
//                         createUser(Email.text, Password.text, context);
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
//                         "Sign In",
//                         style: TextStyle(fontSize: 20),
//                       ),
//                     ),
//                   ),
//                   Center(
//                     child: Padding(
//                       padding: const EdgeInsets.only(top: 20.0),
//                       child: Row(
//                         mainAxisSize:
//                             MainAxisSize.min, // Row ko compact banata hai
//                         mainAxisAlignment:
//                             MainAxisAlignment.center, // Center alignment
//                         children: [
//                           Text(
//                             "Already have an account?",
//                             style: TextStyle(color: Colors.orange),
//                           ),
//                           TextButton(
//                             onPressed: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => Login(),
//                                 ),
//                               );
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
//                             child: Text("Login"),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }


// ignore_for_file: prefer_const_constructors, sort_child_properties_last, non_constant_identifier_names, unnecessary_string_interpolations, use_super_parameters, avoid_print, use_build_context_synchronously

import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pw_validator/flutter_pw_validator.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:test_app/Auth/AuthWrapper.dart';
import 'package:test_app/Auth/Login.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _SigninState();
}

class _SigninState extends State<Signin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: IconThemeData(
          color: Colors.white,
        ),
        title: const Text(
          "Sign Up",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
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
                    "Register Account",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Complete your details or continue \nwith social media",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF757575)),
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                  const SignUpForm(),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                     
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "By continuing your confirm that you agree \nwith our Term and Condition",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF757575),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  final FirebaseAuth _auth = FirebaseAuth.instance;
 
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  User? _user;

  

  Future<void> _saveUserToFirestore(User user) async {
    final userRef = _firestore.collection('Users').doc(user.uid);

    // Create or update user data
    await userRef.set({
      'uid': user.uid,
      'name': user.displayName,
      'Email': user.email,
      'lastSignIn': FieldValue.serverTimestamp(),
      "Type": "Users"
    }, SetOptions(merge: true));
  }
}

const authOutlineInputBorder = OutlineInputBorder(
  borderSide: BorderSide(color: Color(0xFF757575)),
  borderRadius: BorderRadius.all(Radius.circular(100)),
);

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController userController = TextEditingController();

  var PWValidator = false;
  var downloadLink = "";
  


  signup() async {
    showDialog(
        context: context,
        builder: (context) {
          return Center(
              child: LoadingAnimationWidget.staggeredDotsWave(
                  color: Colors.green, size: 50));
        });

    try {
      // Ensure the password is not empty
      if (passwordController.text.isEmpty) {
        throw Exception("Password cannot be empty");
      } else if (PWValidator == true) {
        // Generate a salt
       
        // Hash the password with the generated salt
        // String hashedPassword = BCrypt.hashpw(passwordController.text, salt);

        UserCredential userCredential =
            await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text, // Firebase requires this too
        );

        // Upload image to Firebase Storage if it exists
       

        // Save user data in Firestore with hashed password
        await FirebaseFirestore.instance
            .collection("Users")
            .doc(userCredential.user!.uid)
            .set({
          "name": userController.text,
          "Email": emailController.text,
          "Password": passwordController.text, // Store hashed password
          "Type": "Users"
        });
        Get.snackbar("SignIn", "User Registered and SignIn Seccessfully",
            colorText: Colors.white);
        Get.offAll(Wrapper());
      }
    } catch (e) {
      print("Error: $e");
      Get.snackbar("Error", e.toString(),
          colorText: Colors.white, duration: Duration(seconds: 5));
    }
    Navigator.canPop(context);
  }

  // Show options to choose an image source
 

  // Function to pick image from gallery or camera


  bool _isObsecured = true;

  void togglePasswordVisibility() {
    setState(() {
      _isObsecured = !_isObsecured;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: [

          SizedBox(
            height: 30,
          ),
          TextFormField(
            keyboardType: TextInputType.name,
            controller: userController,
            style: TextStyle(color: Colors.white),
            onSaved: (email) {},
            onChanged: (email) {},
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
                hintText: "Enter your name",
                labelStyle: TextStyle(color: Colors.white),
                labelText: "Name",
                floatingLabelBehavior: FloatingLabelBehavior.always,
                hintStyle: TextStyle(color: Colors.white),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                // suffix: SvgPicture.string(
                //   mailIcon,
                // ),
                suffixIcon: Icon(Icons.person_outline),
                border: authOutlineInputBorder,
                enabledBorder: authOutlineInputBorder,
                focusedBorder: authOutlineInputBorder.copyWith(
                    borderSide: const BorderSide(color: Color(0xFFFF7643)))),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: TextFormField(
              keyboardType: TextInputType.emailAddress,
              controller: emailController,
              style: TextStyle(color: Colors.white),
              onSaved: (email) {},
              onChanged: (email) {},
              textInputAction: TextInputAction.next,
              decoration: InputDecoration(
                  hintText: "Enter your email",
                  labelStyle: TextStyle(color: Colors.white),
                  labelText: "Email",
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  hintStyle: TextStyle(color: Colors.white),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                 
                  border: authOutlineInputBorder,
                  enabledBorder: authOutlineInputBorder,
                  focusedBorder: authOutlineInputBorder.copyWith(
                      borderSide: const BorderSide(color: Color(0xFFFF7643)))),
            ),
          ),
          TextFormField(
            keyboardType: TextInputType.visiblePassword,
            style: TextStyle(color: Colors.white),
            controller: passwordController,
            onSaved: (password) {},
            onChanged: (password) {},
            obscureText: _isObsecured,
            decoration: InputDecoration(
                hintStyle: TextStyle(color: Colors.white),
                labelStyle: TextStyle(color: Colors.white),
                hintText: "Enter your password",
                labelText: "Password",
                floatingLabelBehavior: FloatingLabelBehavior.always,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                suffixIcon: GestureDetector(
                  onTap: () {
                    setState(() {
                      _isObsecured = !_isObsecured;
                    });
                  },
                  child: Icon(
                      _isObsecured ? Icons.visibility_off : Icons.visibility),
                ),
                border: authOutlineInputBorder,
                enabledBorder: authOutlineInputBorder,
                focusedBorder: authOutlineInputBorder.copyWith(
                    borderSide: const BorderSide(color: Color(0xFFFF7643)))),
          ),
          const SizedBox(height: 32),
          elevatedButton(context),
          Padding(
            padding: EdgeInsets.all(10),
           child: FlutterPwValidator(
                        width: MediaQuery.of(context).size.width * 0.96,
                        height: MediaQuery.of(context).size.height * 0.3,
                        minLength: 8,
                        uppercaseCharCount: 1,
                        lowercaseCharCount: 1,
                        numericCharCount: 1,
                        specialCharCount: 1,
                        failureColor: Colors.red.shade900,
                        defaultColor: Colors.red.shade900,
                        successColor: Colors.blue.shade900,
                        onSuccess: () {
                          PWValidator = true;
                        },
                        controller: passwordController,
                      ),
          ),
           const Text(
              "I have an account? ",
              style: TextStyle(color: Color(0xFF757575)),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => Login()));
              },
              child: const Text(
                "Login",
                style: TextStyle(
                  color: Color(0xFFFF7643),
                ),
              ),
            ),
        ],
      ),
    );
  }

  ElevatedButton elevatedButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        if (emailController.text.isEmpty && passwordController.text.isEmpty) {
          Get.snackbar("Error", "Please fill in all fields",
              colorText: Colors.white, duration: Duration(seconds: 5));
        } else if (userController.text.isEmpty) {
          Get.snackbar("Error", "Enter Name",
              colorText: Colors.white, duration: Duration(seconds: 5));
        } else if (!isValidEmail(emailController.text)) {
          Get.snackbar("Error", "Invalid Email",
              colorText: Colors.white, duration: Duration(seconds: 5));
        } else if (!isValidPassword(passwordController.text)) {
          Get.snackbar("Error", "Invalid Password",
              colorText: Colors.white, duration: Duration(seconds: 5));
        } else if (passwordController.text.isNotEmpty &&
            emailController.text.isNotEmpty &&
            userController.text.isNotEmpty) {
          signup();
        }
      },
      child: Text(
        "Sign Up",
        style: TextStyle(color: Colors.white),
      ),
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: const Color(0xFFFF7643),
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 48),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
      ),
    );
  }

  bool isValidEmail(String email) {
    List<String> validEmail = [
      "@gmail.com",
      "@yahoomail.com",
      "@outlook.com",
      "@hotmail.com",
      "@yahoo.com"
    ];
    return validEmail.any((domain) => email.endsWith(domain));
  }

  bool isValidPassword(String password) {
    // RegExp uppercase = RegExp(r'[A-Z]');
    // RegExp lowercase = RegExp(r'[a-z]');
    // RegExp specialCharacter = RegExp(r'[~!@#%^&*()_+\-=\[\]{}|;:<>,.?\\\/]');
    return password.length >= 8 && password.length <= 16;
    // uppercase.hasMatch(password) &&
    // lowercase.hasMatch(password) &&
    // specialCharacter.hasMatch(password);
  }
}

class SocalCard extends StatelessWidget {
  const SocalCard({
    Key? key,
    required this.icon,
    required this.press,
  }) : super(key: key);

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
  const NoAccountText({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Don’t have an account? ",
          style: TextStyle(color: Color(0xFF757575)),
        ),
        GestureDetector(
          onTap: () {
            // Handle navigation to Sign Up
          },
          child: const Text(
            "Sign Up",
            style: TextStyle(
              color: Color(0xFFFF7643),
            ),
          ),
        ),
      ],
    );
  }
}

