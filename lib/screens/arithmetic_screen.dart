import 'package:flutter/material.dart';
import 'package:assignment_3/widgets/my_text_form_field.dart';
import 'package:assignment_3/widgets/my_button.dart';
import 'package:assignment_3/common/showMySnackBar.dart';
import 'dashboard_screen.dart';

class ArithmeticScreen extends StatefulWidget {
  const ArithmeticScreen({super.key});

  @override
  State<ArithmeticScreen> createState() => _ArithmeticScreenState();
}

class _ArithmeticScreenState extends State<ArithmeticScreen> {
  double first = 0;
  double second = 0;
  double result = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Arithmetic Operations"),
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            MyTextFormField(
              onChanged: (value) {
                first = double.tryParse(value) ?? 0;
              },
              text: "Enter first no",
            ),
            const SizedBox(height: 8),

            MyTextFormField(
              onChanged: (value) {
                second = double.tryParse(value) ?? 0;
              },
              text: "Enter second no",
            ),
            const SizedBox(height: 16),

            MyButton(
              text: "SUM",
              onPressed: () {
                setState(() {
                  result = first + second;
                  showMySnackBar(
                      context: context, messege: "Result = $result");
                });
              },
            ),
            const SizedBox(height: 8),

            MyButton(
              text: "Multiplication",
              onPressed: () {
                setState(() {
                  result = first * second;
                  showMySnackBar(
                      context: context, messege: "Result = $result");
                });
              },
            ),
            const SizedBox(height: 8),

            MyButton(
              text: "Subtraction",
              onPressed: () {
                setState(() {
                  result = first - second;
                  showMySnackBar(
                      context: context, messege: "Result = $result");
                });
              },
            ),
            const SizedBox(height: 8),

            MyButton(
              text: "Division",
              onPressed: () {
                setState(() {
                  if (second != 0) {
                    result = first / second;
                    showMySnackBar(
                        context: context, messege: "Result = $result");
                  } else {
                    showMySnackBar(
                        context: context,
                        messege: "Cannot divide by zero");
                  }
                });
              },
            ),
            const SizedBox(height: 16),

            MyButton(
              text: "Back",
              onPressed: () {
                Navigator.pop(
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