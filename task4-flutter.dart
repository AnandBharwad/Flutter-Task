import 'package:flutter/material.dart';

class Task4Flutter extends StatefulWidget {
  const Task4Flutter({super.key});

  @override
  State<Task4Flutter> createState() => _Task4FlutterState();
}

class _Task4FlutterState extends State<Task4Flutter> {
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();

  String displayText = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: "Email",
                  labelStyle: TextStyle(letterSpacing: 6),
                  hintText: "Enter Your Email",
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(18.0),
              child: TextField(
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: "Password",
                  labelStyle: TextStyle(letterSpacing: 6),
                  hintText: "Enter Your Password",
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (_emailController.text.isNotEmpty &&
                      _passwordController.text.isNotEmpty) {
                    String email = _emailController.text.toString();
                    String password = _passwordController.text.toString();

                    displayText = "Email : $email \nPassword : $password";
                  } else {
                    displayText = "Please fill all details";
                  }
                });
              },
              child: Text("Login"),
            ),

            SizedBox(height: 30),

            Text(
              displayText,
              style: TextStyle(color: Colors.lightBlueAccent, fontSize: 22),
            ),
          ],
        ),
      ),
    );
  }
}
