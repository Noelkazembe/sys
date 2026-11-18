import 'package:flutter/material.dart';

class GradeEntry extends StatefulWidget {
  const GradeEntry({super.key});

  @override
  State<GradeEntry> createState() => _GradeEntryState();
}

class _GradeEntryState extends State<GradeEntry> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: .all(8)
      ),
    );
  }
}