import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sign Up")),
      body: ListView(
        padding: EdgeInsets.all(15),
        children: [
          TextFormField(decoration: InputDecoration(hintText: 'Email')),
          SizedBox(height: 15),
          TextFormField(decoration: InputDecoration(hintText: 'Password')),
          SizedBox(height: 20),
          ElevatedButton(onPressed: () {}, child: Text("Sign In")),
          SizedBox(height: 20),
          TextButton(
            onPressed: () {
              Get.toNamed('/signup');
            },
            child: Text("Already have an account? Sign In"),
          ),
        ],
      ),
    );
  }
}
