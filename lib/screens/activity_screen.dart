import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../widgets/stat_row.dart';
import '../widgets/activity_card.dart';

class ActivityScreen extends StatefulWidget {
  const ActivityScreen({super.key});

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  int selectedDay = 17;

  final List<Map<String, dynamic>> days = [
    {'num': 17, 'label': 'M'},
    {'num': 18, 'label': 'T'},
    {'num': 19, 'label': 'W'},
    {'num': 20, 'label': 'T'},
    {'num': 21, 'label': 'F'},
    {'num': 22, 'label': 'S'},
    {'num': 23, 'label': 'S'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Calendar',
                      style: GoogleFonts.dmSans(
                          color: AppColors.textGrey, fontSize: 13)),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Icon(Icons.close, color: AppColors.textDark),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              Text(
                'Daily Activity',
                style: GoogleFonts.dmSans(
                  color: AppColors.textDark,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 20),

              // Calendar strip
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: days.map((d) {
                  final isSelected = d['num'] == selectedDay;
                  return GestureDetector(
                    onTap: () => setState(() => selectedDay = d['num']),
                    child: Column(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.selectedDay
                                : Colors.transparent,
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              '${d['num']}',
                              style: GoogleFonts.dmSans(
                                color: isSelected
                                    ? Colors.white
                                    : AppColors.textDark,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          d['label'],
                          style: GoogleFonts.dmSans(
                            color: AppColors.textGrey,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),

              // Stats
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: const [
                    StatRow(
                      icon: Icons.repeat,
                      value: '10th',
                      label: 'Times',
                    ),
                    Divider(height: 1),
                    StatRow(
                      icon: Icons.timer_outlined,
                      value: '31m 04s',
                      label: "Today's routine",
                    ),
                    Divider(height: 1),
                    StatRow(
                      icon: Icons.bar_chart,
                      value: '120m 45s',
                      label: 'Total amount',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Activity Cards
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: ActivityCard(
                        title: '10 min\nmeditation',
                        subtitle: '⭐ 15   🕐 4h',
                        timerLabel: 'Timer',
                        timerValue: '10 Min',
                        bgColor: AppColors.cardBeige,
                        textColor: AppColors.textDark,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ActivityCard(
                        title: '45 min\nworkout',
                        subtitle: '⭐ 2   🕐 15h',
                        timerLabel: 'Timer',
                        timerValue: '30 Min',
                        bgColor: AppColors.cardOrange,
                        textColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Footer note
              Center(
                child: Text(
                  'This week Thursday was the best performance!',
                  style: GoogleFonts.dmSans(
                    color: AppColors.textGrey,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}