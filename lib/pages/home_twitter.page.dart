import 'package:clone_home_twitter/widgets/custom_button.widget.dart';
import 'package:clone_home_twitter/widgets/social_button.widget.dart';
import 'package:clone_home_twitter/widgets/terms_and_privacy.widget.dart';
import 'package:flutter/material.dart';

class HomeTwitterPage extends StatelessWidget {
  const HomeTwitterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 40),
          child: Column(
            children: [
              Image.asset("assets/images/twitter.png", width: 30),
              const Expanded(
                child: Align(
                  alignment: Alignment.center,
                  child: Align(
                    child: Text(
                      "See what's happening in the world right now",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
              SocialButton(
                pathImage: "assets/images/google.png",
                text: "Continue with Google",
              ),
              SizedBox(height: 15),
              SocialButton(
                pathImage: "assets/images/apple_full.png",
                text: "Continue with Apple",
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: Divider(
                      color: const Color.fromARGB(255, 211, 207, 207),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text("or"),
                  ),
                  Expanded(
                    child: Divider(color: Color.fromARGB(255, 211, 207, 207)),
                  ),
                ],
              ),
              SizedBox(height: 8),
              const CustomButton(text: "Create account"),
              SizedBox(height: 28),
              const TermsAndPrivacy(),
              SizedBox(height: 50),
              Row(
                children: [
                  RichText(
                    text: TextSpan(
                      text: "Have an account already? ",
                      style: TextStyle(color: Colors.black),
                      children: [
                        TextSpan(
                          text: "Log in",
                          style: TextStyle(color: Colors.blue),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
