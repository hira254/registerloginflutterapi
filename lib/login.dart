import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:loginapi/register.dart';
import 'package:http/http.dart' as http;
class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}
TextEditingController email = TextEditingController();
TextEditingController password = TextEditingController();

Future <void> loginUser() async{
 String url = "http://localhost/loginapi/login.php";
 var response = await http.post(Uri.parse(url),
 body: {
"email" : email.text,
"password" : password.text,
 }
 
 );
 jsonDecode(response.body);
}

class _LoginState extends State<Login> {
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
              "Login",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "Login to Your Account",
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
           SizedBox(height: 40),

            // Email Field
          

         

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
              
             loginUser();
                   email.clear();
                    password.clear();
                     Navigator.pushNamed(context, '/home');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightBlue,
                  foregroundColor: Colors.black,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                   borderRadius:  BorderRadius.circular(30),
                    side:  BorderSide(color: Colors.black12),
                  ),
                ),
                child:  Text("Login", style: TextStyle(fontSize: 18)),
              ),
            ),

             SizedBox(height: 25),

            // Footer
           // Footer
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
   Text("don't have an Account "),
    TextButton(
      onPressed: () {
        
     Navigator.push(context, MaterialPageRoute(builder: (context) => (Register())));
     
      },
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
        minimumSize:  Size(0, 0),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child:  Text(
        "Sign up",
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
    );
  }
}