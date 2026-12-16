import 'package:flutter/material.dart';
import 'package:flutter_shop/pages/home.dart';
import 'package:flutter_shop/widgets/support_widget.dart';
import 'package:gap/gap.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset("assets/images/login.png"),

              Center(child: Text("Sign Up", style: AppWidget.boldTextStyle())),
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
                child: TextField(
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "Your name",
                    hintStyle: TextStyle(fontSize: 16, color: Colors.black38),
                    prefixIcon: Icon(Icons.mail_outline, color: Colors.black38),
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
                child: TextField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "Your email",
                    hintStyle: TextStyle(fontSize: 16, color: Colors.black38),
                    prefixIcon: Icon(Icons.mail_outline, color: Colors.black38),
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
                child: TextField(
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
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (c) => Home()),
                  );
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
                      child: Text(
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
                  Navigator.pop(context);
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
    );
  }
}
