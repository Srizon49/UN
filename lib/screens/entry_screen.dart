import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'anonymous_screen.dart';

class EntryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.purpleAccent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.school, size: 80, color: Colors.white),
            SizedBox(height: 10),
            Text(
              "Student Portal",
              style: TextStyle(
                  fontSize: 30,
                  color: Colors.white,
                  fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),

            ElevatedButton.icon(
              icon: Icon(Icons.login),
              label: Text("Login"),
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => LoginScreen()));
              },
            ),

            TextButton(
              child: Text(
                "Continue as Guest",
                style: TextStyle(color: Colors.white),
              ),
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => AnonymousScreen()));
              },
            ),
          ],
        ),
      ),
    );
  }
}
