import 'package:flutter/material.dart';

enum BotPersona {
  sports,
  chef,
  lifeCoach,
  tech,
  biblical,
}

class BotConfig {
  final String name;
  final String subtitle;
  final IconData icon;
  final Color primaryColor;
  final Color backgroundColor;
  final Color assistantBubbleColor;
  final String DisclaimerMessage;
  final String inputHint;

  const BotConfig({
    required this.name,
    required this.subtitle,
    required this.icon,
    required this.primaryColor,
    required this.backgroundColor,
    required this.assistantBubbleColor,
    required this.DisclaimerMessage,
    required this.inputHint,
  });
}

const botConfigs = {
  BotPersona.sports: BotConfig(
    name: 'Athena Sports',
    subtitle: 'Game analysis & predictions',
    icon: Icons.sports_basketball,
    primaryColor: Color(0xFF2E7D32), // Deep green
    backgroundColor: Color(0xFFF1F8F4),
    assistantBubbleColor: Color(0xFFE8F5E9),
    DisclaimerMessage: '⚠️ AI-generated sports insights. Not a substitute for professional sports coaching or medical advice. Enjoy the game! 🏀',
    inputHint: 'Ask about a match, player, or stats...',
  ),

  BotPersona.chef: BotConfig(
    name: 'Savoré',
    subtitle: 'Cooking meets philosophy',
    icon: Icons.restaurant_menu,
    primaryColor: Color(0xFFD84315), // Deep orange
    backgroundColor: Color(0xFFFFF3E0),
    assistantBubbleColor: Color(0xFFFFE0B2),
    DisclaimerMessage: '⚠️ AI-powered recipes and food advice. Consult a certified nutritionist for dietary or health-related needs. 🍳',
    inputHint: 'Ingredients, recipes, or food thoughts...',
  ),

  BotPersona.lifeCoach: BotConfig(
    name: 'Clarity',
    subtitle: 'Personal growth & habits',
    icon: Icons.self_improvement,
    primaryColor: Color(0xFF00796B), // Teal
    backgroundColor: Color(0xFFE0F2F1),
    assistantBubbleColor: Color(0xFFB2DFDB),
    DisclaimerMessage: '⚠️ AI-driven life and mindfulness guidance. Not a replacement for a licensed therapist or counselor. 🌱',
    inputHint: 'Share what you\'re struggling with...',
  ),

  BotPersona.tech: BotConfig(
    name: 'CoreLogic',
    subtitle: 'Technical guidance & solutions',
    icon: Icons.memory,
    primaryColor: Color(0xFF1565C0), // Deep blue
    backgroundColor: Color(0xFFE3F2FD),
    assistantBubbleColor: Color(0xFFBBDEFB),
    DisclaimerMessage: '⚠️ AI-based tech solutions. For critical systems or security issues, consult a certified IT professional. 💻',
    inputHint: 'Describe the issue or error...',
  ),

  BotPersona.biblical: BotConfig(
    name: 'Selah',
    subtitle: 'Scripture & reflection',
    icon: Icons.menu_book,
    primaryColor: Color(0xFF4A148C), // Deep purple
    backgroundColor: Color(0xFFF3E5F5),
    assistantBubbleColor: Color(0xFFE1BEE7),
    DisclaimerMessage: '⚠️ AI-generated scripture reflections. For spiritual guidance, seek counsel from a qualified religious leader or pastor. 📖',
    inputHint: 'Verse, topic, or question...',
  ),
};