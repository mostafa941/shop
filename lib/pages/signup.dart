import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_shop/pages/bottomnav.dart';
import 'package:flutter_shop/pages/login.dart';
import 'package:flutter_shop/services/database.dart';

import 'package:flutter_shop/widgets/support_widget.dart';
import 'package:gap/gap.dart';
import 'package:random_string/random_string.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  String? name, email, password;
  TextEditingController nameController = new TextEditingController();
  TextEditingController emailController = new TextEditingController();
  TextEditingController passwordController = new TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;

  // Function Registeration

  void registeration() async {
    if (name != null && email != null && password != null) {
      try {
        UserCredential userCredential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(email: email!, password: password!);

        setState(() {
          isLoading = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: Colors.greenAccent,
            content: Text(
              "Registeraion Successfully",
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
          ),
        );  

        String Id = randomAlphaNumeric(10);
        Map<String, dynamic> userInfoMap = {
          "Name": nameController.text,
          "Email": emailController.text,
          "Id": Id,
          "Image":
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR3gHwrsMuf0U7QDSh2yfVwAxOwTZAa92Xmy-Tin6Sg5w&s=10",
        };

        await DatabaseMethods().addUserDetails(userInfoMap, Id);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (c) => Bottomnav()),
        );
      } on FirebaseException catch (e) {
        if (e.code == "weak-password") {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.amber,
              content: Text(
                "Password Provided is too weak",
                style: TextStyle(fontSize: 20, color: Colors.white),
              ),
            ),
          );

          setState(() {
            isLoading = false;
          });
        } else if (e.code == "email-already-in-use") {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.redAccent,
              content: Text(
                "Email is Already Exist",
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
                  child: Text("Sign Up", style: AppWidget.boldTextStyle()),
                ),
                Gap(10),
                Center(
                  child: Text(
                    "Please enter your details to continue",
                    style: TextStyle(fontSize: 15, color: Colors.black54),
                  ),
                ),
                Gap(30),
                Text("Name", style: AppWidget.semiboldTextStyle()),
                Gap(10),
                Container(
                  decoration: BoxDecoration(
                    color: Color(0xFFf4f5f9),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: TextFormField(
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter Your Name";
                      }
                      return null;
                    },
                    controller: nameController,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Your name",
                      hintStyle: TextStyle(fontSize: 16, color: Colors.black38),
                      prefixIcon: Icon(
                        Icons.person_2_outlined,
                        color: Colors.black38,
                      ),
                    ),
                  ),
                ),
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

                GestureDetector(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      setState(() {
                        name = nameController.text;
                        email = emailController.text;
                        password = passwordController.text;
                        isLoading = true;
                      });
                      registeration();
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
                                "Sign Up",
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
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (c) => Login()),
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account? ",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black45,
                        ),
                      ),
                      Text(
                        "Sign In",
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
