import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:html/parser.dart' as parser;

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isLoading = false;

  Future<void> login() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter username and password')),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      /// Helper function to extract cookies
      // String extractCookies(http.Response response) {
      //   final raw = response.headers['set-cookie'];
      //   if (raw == null) return '';
      //
      //   return raw
      //       .split(',')
      //       .map((c) => c.split(';')[0])
      //       .join('; ');
      // }
      //
      // /// 1. GET login page
      // final loginPage = await http.get(
      //   Uri.parse('https://news.ycombinator.com/login?goto=news'),
      //   headers: {
      //     'User-Agent': 'Mozilla/5.0',
      //     'Accept': 'text/html',
      //   },
      // );
      //
      // /// 2. Parse HTML to get fnid
      // final document = parser.parse(loginPage.body);
      // final fnid = document
      //     .querySelector('input[name="fnid"]')
      //     ?.attributes['value'];
      //
      // if (fnid == null) {
      //   throw Exception('fnid not found');
      // }
      //
      // /// 3. Extract initial cookies
      // String cookies = extractCookies(loginPage);
      //
      // /// 4. POST login request
      // final response = await http.post(
      //   Uri.parse('https://news.ycombinator.com/y'),
      //   headers: {
      //     'Content-Type': 'application/x-www-form-urlencoded',
      //     'Cookie': cookies,
      //   },
      //   body: {
      //     'fnid': fnid,
      //     'u': username,
      //     'p': password,
      //   },
      // );
      //
      // /// 5. Extract and merge cookies from login response
      // final newCookies = extractCookies(response);
      // if (newCookies.isNotEmpty) {
      //   cookies = '$cookies; $newCookies';
      // }

      /// 6. Check success (HN returns 302 redirect on success)
       const cookie = 'user=madagha&VZ7bMoqHOJkQnfe8ELQvflSYpaa3uFP2';
      // if (response.statusCode == 302) {
        final prefs = await SharedPreferences.getInstance();
        // await prefs.setString('cookie', cookies);
       await prefs.setString('cookie', cookie);

       ScaffoldMessenger.of(context).showSnackBar(
         const SnackBar(content: Text('Fake login (cookie injected)')),
       );
      //   ScaffoldMessenger.of(context).showSnackBar(
      //     const SnackBar(content: Text('Login successful')),
      //   );
      //
      //   print('Login success, cookies saved: $cookies');
      // } else {
      //   throw Exception('Invalid credentials');
      // }

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Login failed: ${e.toString()}')),
      );
      print('error: ${e.toString()}');
    }

    setState(() => isLoading = false);
  }

  ///  LOGOUT
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Logged out')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        actions: [
          IconButton(
            onPressed: logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: usernameController,
              decoration: InputDecoration(labelText: 'Username'),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: passwordController,
              decoration: InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
          ),

          /// ✅ Login button
          isLoading
              ? CircularProgressIndicator()
              : IconButton(
            onPressed: login,
            icon: const Icon(Icons.login),
          ),
        ],
      ),
    );
  }
}