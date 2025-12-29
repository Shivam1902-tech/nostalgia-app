import 'package:flutter/material.dart';

class MemoryCard extends StatelessWidget {
  final String title;
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final Color accentColor;

  const MemoryCard({
    super.key,
    required this.title,
    required this.text,
    required this.backgroundColor,
    required this.textColor,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(22), // ⬅ softer
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.18),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
        ],
        border: Border(
          left: BorderSide(
            color: accentColor,
            width: 5,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  color: textColor,
                ),
          ),
          const SizedBox(height: 10),
          Text(
            text,
            style: TextStyle(
              color: textColor.withOpacity(0.9),
              fontSize: 15.5,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
