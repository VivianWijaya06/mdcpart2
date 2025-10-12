import 'package:flutter/material.dart';
import 'colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About CookPedia'),
        backgroundColor: kShrineBrown200,
        foregroundColor: kShrineBrown900,
      ),
      body: const Center(
        child: Text(
          'About Screen',
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
