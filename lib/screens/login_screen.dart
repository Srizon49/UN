import 'package:flutter/material.dart';
import '../core/regex.dart';
import '../services/auth_service.dart';
import 'admin_screen.dart';
import 'student_screen.dart';

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void loginUser() {
    String email = emailController.text;
    String password = passwordController.text;

    if (!AppRegex.email.hasMatch(email)) {
      showMessage("Invalid Email");
      return;
    }

    if (!AppRegex.password.hasMatch(password)) {
      showMessage("Weak Password");
      return;
    }

    if (email.contains("admin")) {
      AuthService.login(email, "admin");
      Navigator.push(context,
          MaterialPageRoute(builder: (_) => AdminScreen()));
    } else {
      AuthService.login(email, "student");
      Navigator.push(context,
          MaterialPageRoute(builder: (_) => StudentScreen()));
    }
  }

  void showMessage(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(labelText: "Password"),
              obscureText: true,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: loginUser,
              child: Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}
