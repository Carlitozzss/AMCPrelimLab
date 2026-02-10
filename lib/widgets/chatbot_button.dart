import 'package:flutter/material.dart';
import '../models/chatbot_persona.dart';

class ChatbotButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color accentColor;
  final bool isFeatured;
  final BotPersona persona;
  final List<Color> gradientColors;
  final VoidCallback onTap;

  const ChatbotButton({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.accentColor = Colors.indigo,
    this.isFeatured = false,
    required this.persona,
    required this.gradientColors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          height: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                gradientColors[0].withOpacity(0.18),
                gradientColors[1].withOpacity(0.28),
              ],
            ),
            // Subtle border for the card edge
            border: Border.all(
              color: gradientColors[0].withOpacity(0.15),
              width: 1,
            ),
          ),
          child: Stack(
            children: [
              // Soft decorative blob — top right
              Positioned(
                right: -30,
                top: -30,
                child: Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: gradientColors[1].withOpacity(0.12),
                  ),
                ),
              ),
              // Soft decorative blob — bottom left
              Positioned(
                left: 60,
                bottom: -25,
                child: Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: gradientColors[0].withOpacity(0.08),
                  ),
                ),
              ),

              // Main row content
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Character avatar circle (replaces flat icon)
                    Container(
                      width: 62,
                      height: 62,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.55),
                        boxShadow: [
                          BoxShadow(
                            color: gradientColors[0].withOpacity(0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Icon(
                          icon,
                          size: 30,
                          color: gradientColors[0],
                        ),
                      ),
                    ),

                    const SizedBox(width: 16),

                    // Title & subtitle (left-aligned text block)
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: gradientColors[0].withOpacity(0.85),
                              letterSpacing: 0.1,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            subtitle,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey.shade500,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Small forward chevron
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 22,
                      color: gradientColors[0].withOpacity(0.4),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}