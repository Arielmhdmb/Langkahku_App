import 'package:flutter/material.dart';

import '../../../models/tutorial.dart';

class TutorialCard extends StatelessWidget {
  const TutorialCard({super.key, required this.tutorial, required this.onTap});

  final Tutorial tutorial;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Color(0xFFD0D0C8)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tutorial.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      tutorial.difficulty,
                      style: const TextStyle(color: Color(0xFF555555)),
                    ),
                    if (tutorial.summary.isNotEmpty) ...[
                      const SizedBox(height: 5),
                      Text(
                        tutorial.summary,
                        style: const TextStyle(color: Color(0xFF666666)),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right, color: Color(0xFF666666)),
            ],
          ),
        ),
      ),
    );
  }
}
