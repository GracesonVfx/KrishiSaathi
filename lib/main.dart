import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:krishisaathi/pages/authPage.dart';
import 'package:krishisaathi/pages/login_or_register.dart';
import 'firebase_options.dart';
import 'package:krishisaathi/pages/homePage.dart';
import 'package:krishisaathi/utils/routes.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart'; // Import dotenv
// import 'package:rive/rive.dart';

// void main() async{
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
//   runApp(MyApp());
// }
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");

  // await RiveNative.init();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.light,
      theme: ThemeData(
        primarySwatch: Colors.purple,
        textTheme: GoogleFonts.schibstedGroteskTextTheme(),
      ),
      routes: {
        "/" : (context) => Authpage(),
        MyRoutes.loginRoute: (context) => LoginOrRegisterPage(),
        MyRoutes.homeRoute: (context) => Homepage(),
      },
    );
  }
}
