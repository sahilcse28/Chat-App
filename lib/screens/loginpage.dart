import 'package:chat_app/screens/homepage.dart';
import 'package:flutter/material.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  bool _obscure = true;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _validateAndLogin() {
    String name = _nameController.text.trim();
    String password = _passwordController.text;

    final RegExp nameRegExp = RegExp(r'^[a-zA-Z]+$'); // Only letters allowed in name

    if (name.isEmpty && password.isEmpty) {
      _showSnackbar("Please enter both name and password");
    } else if (name.isEmpty) {
      _showSnackbar("Please enter your name");
    } else if (!nameRegExp.hasMatch(name)) {
      _showSnackbar("Please enter a valid username (letters only)");
    } else if (password.isEmpty) {
      _showSnackbar("Please enter your password");
    } else if (password.length < 6) {
      _showSnackbar("Password must be at least 6 characters");
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const Homepage()),
      );
    }
  }


  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.grey,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Sign up", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
            const SizedBox(height: 80),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                hintText: "Name",
                labelText: "Enter Your Name",
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _passwordController,
              obscureText: _obscure,
              decoration: InputDecoration(
                hintText: "Password",
                labelText: "Password",
                suffixIcon: IconButton(
                  icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
                  onPressed: () {
                    setState(() {
                      _obscure = !_obscure;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _validateAndLogin,
              child: const Center(child: Text("Sign up")),
            ),
          ],
        ),
      ),
    );
  }
}
