import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sign In")),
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
            child: Text("Don't have an account? Sign Up"),
          ),
        ],
      ),
    );
  }
}
