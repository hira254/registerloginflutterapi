import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:loginapi/login.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();

}

TextEditingController name = TextEditingController();
TextEditingController email = TextEditingController();
TextEditingController password = TextEditingController();

Future <void> registerUser() async{
var url = "http://localhost/loginapi/register.php";
var result = await http.post(Uri.parse(url),
body: {
  "name" : name.text,
   "email" : email.text,
    "password" : password.text,
}
);
jsonDecode(result.body);
}
class _RegisterState extends State<Register> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Sign up",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "Create an account, It's free",
              style: TextStyle(color: Colors.grey[600], fontSize: 16),
            ),
           SizedBox(height: 40),

            // Email Field
            TextField(
              controller: name,
              decoration: InputDecoration(
                labelText: "Name",
                labelStyle: TextStyle(color: Colors.grey),
                focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue)),
              ),
            ),

           SizedBox(height: 20),

            // Password Field
             TextField(
              controller: email,
            
              decoration: InputDecoration(
                labelText: "Email",
                labelStyle: TextStyle(color: Colors.grey),
              ),
            ),

             SizedBox(height: 20),

            // Confirm Password Field
          TextField(
            controller: password,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                labelStyle: TextStyle(color: Colors.grey),
              ),
            ),

             SizedBox(height: 50),

            // Main Action Button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  registerUser();
                  name.clear();
                   email.clear();
                    password.clear();
                    Navigator.pushNamed(context, '/login');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,

                  foregroundColor: Colors.black,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                    side:  BorderSide(color: Colors.black12),
                  ),
                ),
                child:  Text("Sign Up", style: TextStyle(fontSize: 18)),
              ),
            ),

             SizedBox(height: 25),

            // Footer
           // Footer
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    const Text("Already have an account? "),
    TextButton(
      onPressed: () {
     Navigator.push(context, MaterialPageRoute(builder: (context) => (Login())));
     
      },
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        minimumSize: const Size(0, 0),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: const Text(
        "Log In",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.blue, 
        ),
      ),
    ),
  ],
),
          ],
        ),
      ),
    ); // Only one semicolon needed here to close the return Scaffold statement.
  }
}