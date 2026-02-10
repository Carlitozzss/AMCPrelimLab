import 'package:flutter/material.dart';
import '../widgets/chatbot_button.dart';
import '../widgets/history_item_widget.dart';
import '../models/chatbot_persona.dart';
import '../models/chat_history_model.dart';
import '../services/history_manager.dart';
import '../screens/chat_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<ChatHistory> _histories = [];
  bool _isLoadingHistory = true;

  // Define Matcha Colors
  final Color matchaBackground = const Color(0xFFF1F4E8); // Light Matcha Cream
  final Color matchaDark = const Color(0xFF556B2F);       // Dark Olive/Matcha
  final Color matchaMedium = const Color(0xFF8DA06B);     // Soft Matcha Green

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadHistories();
  }

  Future<void> _loadHistories() async {
    final histories = await HistoryManager.getAllHistories();
    if (mounted) {
      setState(() {
        _histories = histories;
        _isLoadingHistory = false;
      });
    }
  }

  Future<void> _deleteHistory(String id) async {
    await HistoryManager.deleteHistory(id);
    await _loadHistories();

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Chat deleted'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  void _openNewChat(BotPersona persona) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ChatScreen(persona: persona),
      ),
    ).then((_) => _loadHistories());
  }

  void _openHistoryChat(ChatHistory history) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            ChatScreen(persona: history.persona, existingHistory: history),
      ),
    ).then((_) => _loadHistories());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // CHANGED: Background to Matcha color
      backgroundColor: matchaBackground,
      body: SafeArea(
        child: Column(
          children: [
            // Header section
            Container(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ChatBot Hub',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      // CHANGED: Text color to Dark Matcha
                      color: matchaDark,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Choose your specialized assistant',
                    style: TextStyle(
                      fontSize: 16,
                      // CHANGED: Text color to Medium Matcha
                      color: matchaMedium,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            // Tab bar
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: matchaDark.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: TabBar(
                controller: _tabController,
                indicatorSize: TabBarIndicatorSize.tab,
                indicator: BoxDecoration(
                  // CHANGED: Indicator to Matcha Green
                  color: matchaMedium,
                  borderRadius: BorderRadius.circular(12),
                ),
                indicatorPadding: const EdgeInsets.symmetric(
                  horizontal: 4,
                  vertical: 6,
                ),
                labelColor: Colors.white,
                unselectedLabelColor: matchaMedium.withOpacity(0.7),
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
                unselectedLabelStyle: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
                dividerColor: Colors.transparent,
                tabs: const [
                  Tab(
                    icon: Icon(Icons.chat_bubble_outline, size: 20),
                    text: 'Bots',
                  ),
                  Tab(icon: Icon(Icons.history, size: 20), text: 'History'),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Tab content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  // Bots tab
                  _buildBotsTab(),

                  // History tab
                  _buildHistoryTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBotsTab() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      children: [
        ChatbotButton(
          icon: Icons.sports_basketball,
          title: 'Sports Analyst',
          subtitle: 'Stats, predictions & insights',
          accentColor: const Color(0xFF2E7D32),
          isFeatured: false,
          persona: BotPersona.sports,
          gradientColors: const [Color(0xFF2E7D32), Color(0xFF66BB6A)],
          onTap: () => _openNewChat(BotPersona.sports),
        ),
        ChatbotButton(
          icon: Icons.restaurant_menu,
          title: 'Chef & Food Philosopher',
          subtitle: 'Recipes, flavors & wisdom',
          accentColor: const Color(0xFFD84315),
          isFeatured: false,
          persona: BotPersona.chef,
          gradientColors: const [Color(0xFFD84315), Color(0xFFFF6F00)],
          onTap: () => _openNewChat(BotPersona.chef),
        ),
        ChatbotButton(
          icon: Icons.self_improvement,
          title: 'Life Coach',
          subtitle: 'Growth, habits & mindfulness',
          accentColor: const Color(0xFF00796B),
          isFeatured: false,
          persona: BotPersona.lifeCoach,
          gradientColors: const [Color(0xFF00796B), Color(0xFF26A69A)],
          onTap: () => _openNewChat(BotPersona.lifeCoach),
        ),
        ChatbotButton(
          icon: Icons.memory,
          title: 'Tech Consultant',
          subtitle: 'Solutions & troubleshooting',
          accentColor: const Color(0xFF1565C0),
          isFeatured: false,
          persona: BotPersona.tech,
          gradientColors: const [Color(0xFF1565C0), Color(0xFF42A5F5)],
          onTap: () => _openNewChat(BotPersona.tech),
        ),
        ChatbotButton(
          icon: Icons.menu_book,
          title: 'Biblical Wisdom',
          subtitle: 'Scripture & reflection',
          accentColor: const Color(0xFF4A148C),
          isFeatured: false,
          persona: BotPersona.biblical,
          gradientColors: const [Color(0xFF4A148C), Color(0xFF7B1FA2)],
          onTap: () => _openNewChat(BotPersona.biblical),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildHistoryTab() {
    if (_isLoadingHistory) {
      return Center(child: CircularProgressIndicator(color: matchaMedium));
    }

    if (_histories.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // CHANGED: Icon color to Matcha
            Icon(Icons.history, size: 80, color: matchaMedium.withOpacity(0.3)),
            const SizedBox(height: 16),
            Text(
              'No chat history yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: matchaDark.withOpacity(0.7),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Start a conversation with a bot!',
              style: TextStyle(fontSize: 14, color: matchaMedium),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      color: matchaMedium,
      onRefresh: _loadHistories,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _histories.length,
        itemBuilder: (context, index) {
          final history = _histories[index];
          return HistoryItem(
            history: history,
            onTap: () => _openHistoryChat(history),
            onDelete: () => _deleteHistory(history.id),
          );
        },
      ),
    );
  }
}