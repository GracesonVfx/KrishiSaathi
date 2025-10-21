import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:krishisaathi/components/myButton.dart';
import 'package:krishisaathi/components/myTextField.dart';
import 'package:krishisaathi/components/squareTile.dart';
import 'package:rive/rive.dart';

class RegisterPage extends StatefulWidget {
  final Function()? onTap;
  const RegisterPage({super.key, required this.onTap});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  //sign up user method
  void signUserUp() async {
    // show loading circle
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(child: CircularProgressIndicator()),
    );

    //try creating the user
    try {
      if(passwordController.text == confirmController.text){
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: usernameController.text.trim(),
          password: passwordController.text.trim(),
        );
      }
      else{
        showError("Passwords don't match");
      }

      // close the loading dialog
      Navigator.pop(context);

      // optionally navigate to home page
      // Navigator.pushReplacementNamed(context, "/home");

    } on FirebaseAuthException catch (e) {
      Navigator.pop(context); // close loading

      if (e.code == 'user-not-found') {
        showError("No user found for that email");
      } else if (e.code == 'wrong-password') {
        showError("Incorrect password");
      } else {
        showError("Something went wrong: ${e.message}");
      }
    }
  }

  void showError(String message) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Login Failed"),
          content: Text(message),
        );
      },
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Center(
        child: Stack(
          children: [
            RiveAnimation.asset("assets/RiveAssets/shapes.riv"),
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                child: SizedBox(),
              ),
            ),
            SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 40),
                  //logo
                  Icon(Icons.lock, size: 60),

                  //we missed you
                  SizedBox(height: 12),
                  Text(
                    "Let\'s create an account for you!!",
                    style: TextStyle(color: Colors.grey[700], fontSize: 20),
                  ),

                  //username
                  SizedBox(height: 50),
                  Mytextfield(
                    labelText: "Username",
                    hintText: "Enter Username",
                    controller: usernameController,
                    obscure: false,
                  ),

                  //password
                  SizedBox(height: 20),
                  Mytextfield(
                    labelText: "Password",
                    hintText: "Enter Password",
                    controller: passwordController,
                    obscure: true,
                  ),

                  //confirm password
                  SizedBox(height: 20),
                  Mytextfield(
                    labelText: "Password",
                    hintText: "Confirm Password",
                    controller: confirmController,
                    obscure: true,
                  ),

                  //forgot password
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          "Forgot Password??",
                          style: TextStyle(color: Colors.grey[700]),
                        ),
                      ],
                    ),
                  ),

                  //signin button
                  SizedBox(height: 30),
                  Mybutton(onTap: signUserUp),

                  //continue with
                  SizedBox(height: 50),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Row(
                      children: [
                        Expanded(child: Divider()),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10.0),
                          child: Text("Or Continue with"),
                        ),
                        Expanded(child: Divider()),
                      ],
                    ),
                  ),

                  //Apple + Google
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      //google
                      Squaretile(imagePath: 'assets/images/google.png'),
                      //apple
                      SizedBox(width: 20),
                      Squaretile(imagePath: 'assets/images/apple.png'),
                    ],
                  ),

                  //not a member register now
                  SizedBox(height: 25),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("Already have an account? "),
                      GestureDetector(
                        onTap: widget.onTap,
                        child: Text(
                          " Login Now!",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}