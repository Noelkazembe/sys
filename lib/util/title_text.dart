import 'package:flutter/material.dart';

class TitleText extends StatelessWidget {
  final String title;
  
  const TitleText({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
    title,
    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
      fontWeight: FontWeight.bold,
      color: const Color(0xFF1E3A8A),
    ),
  );
  }
}