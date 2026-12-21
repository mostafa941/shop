import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_shop/pages/bottomnav.dart';
import 'package:flutter_shop/pages/home.dart';
import 'package:flutter_shop/pages/signup.dart';
import 'package:flutter_shop/widgets/support_widget.dart';
import 'package:gap/gap.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  String? email, password;

  TextEditingController emailController = new TextEditingController();
  TextEditingController passwordController = new TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;

  // Function Registeration

  void userLogin() async {
    if (email != null && password != null) {
      try {
        UserCredential userCredential = await FirebaseAuth.instance
            .signInWithEmailAndPassword(email: email!, password: password!);

        setState(() {
          isLoading = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.greenAccent,
            content: Text(
              "Login Successfully",
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (c) => Bottomnav()),
        );
      } on FirebaseException catch (e) {
        if (e.code == "wrong-password") {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.redAccent,
              content: Text(
                "Password Provided is Wrong",
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          );

          setState(() {
            isLoading = false;
          });
        } 
        else if (e.code == "user-not-found") {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.redAccent,
              content: Text(
                "No User Found for that Email",
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          );
          setState(() {
            isLoading = false;
          });
        }
        else if (e.code == "invalid-credential") {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.redAccent,
              content: Text(
                "Invalid Email or Password",
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          );
          setState(() {
            isLoading = false;
          });
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset("assets/images/login.png"),

                Center(
                  child: Text("Sign In", style: AppWidget.boldTextStyle()),
                ),
                Gap(10),
                Center(
                  child: Text(
                    "Please enter your details to continue",
                    style: TextStyle(fontSize: 15, color: Colors.black54),
                  ),
                ),
                Gap(40),
                Text("Email", style: AppWidget.semiboldTextStyle()),
                Gap(10),
                Container(
                  decoration: BoxDecoration(
                    color: Color(0xFFf4f5f9),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: TextFormField(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter Your Email";
                      }
                      return null;
                    },
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Your email",
                      hintStyle: TextStyle(fontSize: 16, color: Colors.black38),
                      prefixIcon: Icon(
                        Icons.mail_outline,
                        color: Colors.black38,
                      ),
                    ),
                  ),
                ),
                Gap(20),
                Text("Password", style: AppWidget.semiboldTextStyle()),
                Gap(10),
                Container(
                  decoration: BoxDecoration(
                    color: Color(0xFFf4f5f9),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: TextFormField(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter Your Password";
                      }
                      return null;
                    },
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Your password",
                      hintStyle: TextStyle(fontSize: 16, color: Colors.black38),
                      prefixIcon: Icon(Icons.password, color: Colors.black38),
                    ),
                  ),
                ),

                Gap(20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Forgot Password?",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF448AFF),
                      ),
                    ),
                  ],
                ),
                Gap(25),
                GestureDetector(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      setState(() {
                        email = emailController.text;
                        password = passwordController.text;
                        isLoading = true;
                      });
                      userLogin();
                    }
                  },
                  child: Center(
                    child: Container(
                      height: 50,
                      width: MediaQuery.of(context).size.width / 1.8,
                      decoration: BoxDecoration(
                        color: Colors.blueAccent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: isLoading
                            ? CircularProgressIndicator(color: Colors.white)
                            : Text(
                                "Login",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),
                  ),
                ),
                Gap(15),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account? ",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black45,
                        ),
                      ),
                      Text(
                        "Sign Up",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueAccent,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
