import 'package:flutter/material.dart';

import '../../../models/tutorial.dart';

class PopularTutorialList extends StatelessWidget {
  const PopularTutorialList({
    super.key,
    required this.tutorials,
    required this.onTutorialTap,
  });

  final List<Tutorial> tutorials;
  final ValueChanged<Tutorial> onTutorialTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final tutorial in tutorials) ...[
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => onTutorialTap(tutorial),
              style: OutlinedButton.styleFrom(
                alignment: Alignment.centerLeft,
                foregroundColor: const Color(0xFF202020),
                backgroundColor: Colors.white,
                side: const BorderSide(color: Color(0xFFD0D0C8)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 13,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      tutorial.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: Color(0xFF777777)),
                ],
              ),
            ),
          ),
          if (tutorial != tutorials.last) const SizedBox(height: 8),
        ],
      ],
    );
  }
}
