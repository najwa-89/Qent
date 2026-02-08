import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:qent/core/app_assets.dart';
import 'package:qent/view/screen/signup_screen.dart';

class ResetPassword extends StatelessWidget {
  const ResetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16),
              Row(
                children: [
                  Image.asset(AppAssets.circleIcon, width: 40),
                  SizedBox(width: 10),
                  Text(
                    'Qent',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 90),
              Center(
                child: Text(
                  'Reset your password',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: 12),
              Center(
                child: Text(
                  "Enter the email address associated with your account and\n we'll send you a link to reset your password.",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
              ),
              SizedBox(height: 32),

              TextFormField(
                decoration: InputDecoration(
                  hintText: "Email",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {},

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(26),
                    ),
                  ),

                  child: Text(
                    "Continue ",
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
              SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    'Return to sing in',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ),

              Spacer(),
              Center(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.apple),
                  label: Text("Apple pay"),
                ),
              ),
              SizedBox(height: 12),
              //google pay
              Center(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.g_mobiledata),
                  label: Text("Google Pay"),
                ),
              ),

              SizedBox(height: 50),

              Center(
                child: RichText(
                  text: TextSpan(
                    text: "Create a  ",
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                    children: [
                      TextSpan(
                        text: "new account",
                        style: TextStyle(color: Colors.black),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => SignupScreen()),
                            );
                            //الانتقال للصفحة الثانيه
                          },
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
