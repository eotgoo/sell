import 'package:flutter/material.dart';

class Alert extends StatelessWidget {
  // final String
  final String message;
  final String description;
  const Alert({super.key, required this.message, this.description = ""});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.1),
        border: Border.all(color: Colors.blue.withOpacity(0.2)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message,
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          Text(description)
        ],
      ),
    );
  }
}
