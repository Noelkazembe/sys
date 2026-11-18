import 'package:flutter/material.dart';

Widget buildStatusBadge(String status) {
    Color bg = Colors.grey.shade100;
    Color text = Colors.grey.shade800;
    if (status == 'Paid') {
      bg = Colors.green.shade50;
      text = Colors.green.shade700;
    } else if (status == 'Pending') {
      bg = Colors.orange.shade50;
      text = Colors.orange.shade700;
    } else if (status == 'Overdue'|| status == "Not Paid") {
      bg = Colors.red.shade50;
      text = Colors.red.shade700;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(
        status,
        style: TextStyle(color: text, fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }

