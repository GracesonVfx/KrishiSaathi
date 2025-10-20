import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:krishisaathi/pages/homePage.dart';
import 'package:krishisaathi/pages/login_or_register.dart';
import 'package:krishisaathi/pages/signUp.dart';

class Authpage extends StatelessWidget {
  const Authpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(stream: FirebaseAuth.instance.authStateChanges(), builder: (context, snapshot){
        //user is logged in
        if(snapshot.hasData){
          return Homepage();
        }

        //user NOT logged
        else{
          return LoginOrRegisterPage();
        }
      }),
    );
  }
}