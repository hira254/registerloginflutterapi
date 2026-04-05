import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding:  EdgeInsets.all(30.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Ek pyara sa icon ya image
               Icon(
                  Icons.celebration,
                  size: 100,
                  color: Colors.blue,
                ),
                
                SizedBox(height: 30),

                // Welcome Text
               Text(
                  "Welcome Home!",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

               SizedBox(height: 10),

                Text(
                  "You have successfully logged into your account.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),

                SizedBox(height: 50),

                // Logout ya Get Started Button
                // SizedBox(
                //   width: double.infinity,
                //   height: 55,
                //   child: ElevatedButton(
                //     onPressed: () {
                  
                //       Navigator.pop(context);
                //     },
                //     style: ElevatedButton.styleFrom(
                //       backgroundColor: Colors.black,
                //       foregroundColor: Colors.white,
                //       shape: RoundedRectangleBorder(
                //         borderRadius: BorderRadius.circular(30),
                //       ),
                //     ),
                //     child: Text("Logout", style: TextStyle(fontSize: 18)),
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}