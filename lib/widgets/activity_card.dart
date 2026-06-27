import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ActivityCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String timerLabel;
  final String timerValue;
  final Color bgColor;
  final Color textColor;

  const ActivityCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.timerLabel,
    required this.timerValue,
    required this.bgColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.dmSans(
              color: textColor,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: GoogleFonts.dmSans(
              color: textColor.withOpacity(0.7),
              fontSize: 11,
            ),
          ),
          const Spacer(),
          Text(
            timerLabel,
            style: GoogleFonts.dmSans(
              color: textColor.withOpacity(0.7),
              fontSize: 10,
            ),
          ),
          Text(
            timerValue,
            style: GoogleFonts.dmSans(
              color: textColor,
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}