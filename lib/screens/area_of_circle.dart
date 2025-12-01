
import 'package:assignment_3/common/showMySnackBar.dart';
import 'package:assignment_3/widgets/my_button.dart';
import 'package:assignment_3/widgets/my_text_form_field.dart';
import 'package:flutter/material.dart';

import 'dashboard_screen.dart';

class AreaOfCircle extends StatefulWidget {
  const AreaOfCircle({super.key});

  @override
  State<AreaOfCircle> createState() => _AreaOfCircle();
}

class _AreaOfCircle extends State<AreaOfCircle> {
  double radius = 0;
  double area = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Area of Circle"),
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: EdgeInsets.all(8),
        child: Column(
          children: [
            SizedBox(
              child: MyTextFormField(onChanged: (value){
              radius = double.parse(value);
              }, text: "Enter Radius"),
            ),
            SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child:MyButton(onPressed:() {
                setState(() {
                area = radius * radius * 3.14;
                showMySnackBar(context: context, messege: "Result= $area");
                });
                }, text: "Calculate")),
          ],
        ),
      ),
    );
  }
}
