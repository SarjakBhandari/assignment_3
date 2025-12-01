import 'package:assignment_3/screens/palindrome_screen.dart';
import 'package:assignment_3/screens/simple_interest_screen.dart';
import 'package:flutter/material.dart';

import 'area_of_circle.dart';
import 'arithmetic_screen.dart';
import 'package:assignment_3/widgets/my_button.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 8),
              MyButton(
                text: "Arithmetic",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ArithmeticScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),
              MyButton(
                text: "Simple Interest",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SimpleInterestScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),
              MyButton(
                text: "Area of Circle",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AreaOfCircle(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),
              MyButton(
                text: "Palindrome",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PalindromeScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}