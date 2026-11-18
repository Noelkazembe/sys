import 'package:flutter/material.dart';

class ActionButton extends StatelessWidget {
  final String label; 
  final IconData myIcon;
  const ActionButton({super.key, required this.label, required this.myIcon});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: Icon(myIcon),
      label:  Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
    );
  }
}