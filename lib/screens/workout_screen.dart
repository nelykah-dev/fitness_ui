import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../widgets/tag_chip.dart';
import 'activity_screen.dart';

class WorkoutScreen extends StatelessWidget {
  const WorkoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Fond dégradé sombre
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0xFF2A2A3E), Color(0xFF1A1A2E)],
              ),
            ),
          ),

          // Image de fond (remplace par ton image)
          Positioned.fill(
            child: Opacity(
              opacity: 0.5,
              child: Image.network(
                'https://images.unsplash.com/photo-1518611012118-696072aa579a?w=600',
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Dégradé bas
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Color(0xCC1A1A2E)],
                  stops: [0.4, 1.0],
                ),
              ),
            ),
          ),

          // Contenu
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // AppBar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.arrow_back_ios_new,
                            color: Colors.white, size: 16),
                      ),
                      Text(
                        'Time stack',
                        style: GoogleFonts.dmSans(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.edit_outlined,
                            color: Colors.white, size: 16),
                      ),
                    ],
                  ),

                  const Spacer(),

                  // Titre
                  Text(
                    'Morning\nWorkout',
                    style: GoogleFonts.dmSans(
                      color: Colors.white,
                      fontSize: 40,
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Stats row
                  Row(
                    children: [
                      const Icon(Icons.favorite_border,
                          color: Colors.white60, size: 16),
                      const SizedBox(width: 4),
                      Text('74',
                          style: GoogleFonts.dmSans(
                              color: Colors.white60, fontSize: 12)),
                      const SizedBox(width: 16),
                      const Icon(Icons.access_time,
                          color: Colors.white60, size: 16),
                      const SizedBox(width: 4),
                      Text('8 hours',
                          style: GoogleFonts.dmSans(
                              color: Colors.white60, fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Tags
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: const [
                      TagChip(label: '#hydration'),
                      TagChip(label: '#lifestyle'),
                      TagChip(label: '#healthy'),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Infos
                  Row(
                    children: [
                      const Icon(Icons.flash_on,
                          color: Colors.white60, size: 16),
                      const SizedBox(width: 6),
                      Text('Morning activity',
                          style: GoogleFonts.dmSans(
                              color: Colors.white60, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.check_circle_outline,
                          color: Colors.white60, size: 16),
                      const SizedBox(width: 6),
                      Text('4 successful days',
                          style: GoogleFonts.dmSans(
                              color: Colors.white60, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // Bouton Start
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const ActivityScreen()),
                    ),
                    child: Container(
                      width: double.infinity,
                      height: 56,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.play_arrow,
                              color: Color(0xFF1A1A2E)),
                          const SizedBox(width: 8),
                          Text(
                            'Start',
                            style: GoogleFonts.dmSans(
                              color: const Color(0xFF1A1A2E),
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}