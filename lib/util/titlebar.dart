import 'package:flutter/material.dart';

class Titlebar extends StatelessWidget {
  final String title;
  const Titlebar({super.key,required this.title});

  @override
  Widget build(BuildContext context) {
    return  AppBar(
        title: Text(
          title,
          style: TextStyle(
            fontWeight: .bold,
            fontSize: 30,
            overflow: TextOverflow.ellipsis
          ),
        ),
      );
  }
}