import 'dart:convert';

import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16.0),
            child: const TextField(
              decoration: InputDecoration(labelText: 'Username'),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16.0),
            child: const TextField(
              decoration: InputDecoration(labelText: 'Password'),
              obscureText: true,
            ),
          ),
          IconButton(
            onPressed: () => print('Login pressed'),
            icon: const Icon(Icons.login),
          ),
        ],
      ),
    );
  }
}
