import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'package:assignment_3/widgets/my_text_form_field.dart';
import 'package:assignment_3/widgets/my_button.dart';

class PalindromeScreen extends StatefulWidget {
  const PalindromeScreen({super.key});

  @override
  State<PalindromeScreen> createState() => _PalindromeScreen();
}

class _PalindromeScreen extends State<PalindromeScreen> {
  int number = 0;
  String msg = "";

  bool isPalindrome(int num) {
    int original = num;
    int reverse = 0;
    while (original != 0) {
      reverse = reverse * 10 + (original % 10);
      original = original ~/ 10;
    }
    return num == reverse;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Palindrome Calculation"),
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            MyTextFormField(
              onChanged: (value) {
                setState(() {
                  number = int.tryParse(value) ?? 0;
                  msg = "";
                });
              },
              text: "Enter number",
            ),
            const SizedBox(height: 8),
            MyButton(
              text: "Check",
              onPressed: () {
                setState(() {
                  msg = isPalindrome(number)
                      ? "$number is a palindrome"
                      : "$number is not a palindrome";
                });
              },
            ),
            const SizedBox(height: 8),
            Text(
              msg,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            MyButton(
              text: "Back",
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const Dashboard()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}