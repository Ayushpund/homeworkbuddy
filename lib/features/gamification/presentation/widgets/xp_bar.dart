import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import 'package:google_fonts/google_fonts.dart';

class XPBar extends StatelessWidget {
  final int currentXP;
  final int maxXP;
  final int level;

  const XPBar({
    Key? key,
    required this.currentXP,
    required this.maxXP,
    required this.level,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Calculate percentage
    final double percentage = (currentXP / maxXP).clamp(0.0, 1.0);

    return Stack(
      children: [
        // Level Badge
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppTheme.royalGold,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.black, width: 2),
            boxShadow: [BoxShadow(color: Colors.black, offset: Offset(2, 2))],
          ),
          child: Center(
            child: Text(
              "$level",
              style: GoogleFonts.fredoka(
                  fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ),
        ),

        // Bar
        Padding(
          padding: const EdgeInsets.only(left: 30.0, top: 10),
          child: Container(
            height: 20,
            width: 150,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.black, width: 2),
            ),
            child: Stack(
              children: [
                FractionallySizedBox(
                  widthFactor: percentage,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppTheme.emeraldGreen,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    "$currentXP / $maxXP XP",
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
