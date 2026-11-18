import 'package:flutter/material.dart';

class StudentInfo extends StatelessWidget {
  const StudentInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Center(
            child: CircleAvatar(
              radius: 60,
              child: Icon(
                Icons.person,
                size: 50,
              ),
            ),
          ),

          SizedBox(
            height: 10,
          ),


          SelectableText(
            "Student Name (reg#)",
            style: TextStyle(
              fontWeight: .bold,
              color: const Color.fromARGB(255, 27, 40, 63),
            ),
          ),

          SizedBox(
            height: 10,
          ),

          Text(
            "Gender: male"
          ),

          SizedBox(
            height: 10,
          ),

          Text(
            "Class: Form1"
          ),

          SizedBox(
            height: 10,
          ),

          Text(
            "Fees Status: Paid"
          ),
        ],
      ),
    );
  }
}