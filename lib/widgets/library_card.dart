import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class LibraryCard extends StatelessWidget {
  final String title;
  final String text;
  final String? link;
  final Color backgroundColor;
  final Color textColor;
  final Color accentColor;

  const LibraryCard({
    super.key,
    required this.title,
    required this.text,
    required this.backgroundColor,
    required this.textColor,
    required this.accentColor,
    this.link,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 22,
            offset: const Offset(0, 8),
          ),
        ],
        border: Border(
          left: BorderSide(
            color: accentColor,
            width: 4,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 Title
          Text(
            title,
            style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                  color: textColor,
                  fontSize: 17,
                ),
          ),

          const SizedBox(height: 6),

          // 🔹 Description
          Text(
            text,
            style: TextStyle(
              color: textColor.withOpacity(0.85),
              fontSize: 14.5,
              height: 1.55,
            ),
          ),

          // 🔹 Explore Button (platform-safe)
          if (link != null)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: TextButton(
                onPressed: () async {
                  final uri = Uri.tryParse(link!);
                  if (uri == null) return;

                  await launchUrl(uri);
                },
                child: const Text("▶ Explore"),
              ),
            ),
        ],
      ),
    );
  }
}
