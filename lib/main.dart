import 'package:flutter/material.dart';
import 'package:loginapi/home.dart';
import 'package:loginapi/register.dart';
import 'login.dart'; 
void main(){
runApp(MaterialApp(
  debugShowCheckedModeBanner: false,
  home: Register(),
    routes: {
      
        '/login': (context) => Login(),
         '/home': (context) => Home(), 
      },
));
}