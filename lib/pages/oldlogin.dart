import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
import 'package:krishisaathi/utils/routes.dart';

class LoginPage extends StatefulWidget {

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String name = "";
  bool changeButton = false;
  final _formKey = GlobalKey<FormState>();

  moveToHome(BuildContext context) async {
    final form = _formKey.currentState;
    if (form != null && form.validate()){
    setState(() {
      changeButton=true;
    });
    await Future.delayed(Duration(milliseconds: 600));
    await Navigator.pushNamed(context, MyRoutes.homeRoute);
    setState(() {
      changeButton=false;
    });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(height: 30),
              Image.asset("assets/images/hey.png"),
              SizedBox(height: 20),
              Text(
                "Welcome $name",
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.w900),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 16.0,
                  horizontal: 30.0,
                ),
                child: Column(
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        hintText: "Enter Username",
                        labelText: "Username",
                      ),
                      onChanged: (value) => {name = value, setState(() {})},
                      validator: (value){
                        if(value == null || value.isEmpty){
                          return "Username cannot be Empty";
                        }else{
                          return null;
                        }
                      },
                    ),
                    TextFormField(
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "Enter Password",
                        labelText: "Password",
                      ),
                      validator: (value){
                        if(value == null || value.isEmpty){
                          return "Password cannot be Empty";
                        }else if(value.length < 8){
                          return "Password should contain more than 8 characters";
                        }else{
                          return null;
                        }
                      },
                    ),
                    SizedBox(height: 10),

                    Material(
                      child: InkWell(

                        onTap: () => moveToHome(context),
                        child: AnimatedContainer(
                          decoration: BoxDecoration(
                            color: Colors.deepPurple,
                            borderRadius: BorderRadius.circular(changeButton? 40:5),
                          ),
                          duration: Duration(milliseconds: 600),
                          width: changeButton? 40:150,
                          height: 40,
                          alignment: Alignment.center,
                          child: changeButton? Icon(Icons.done, color: Colors.white,):Text(
                            "Login",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
