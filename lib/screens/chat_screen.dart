import 'package:flutter/material.dart';
import '../models/message_model.dart';
import '../models/chat_history_model.dart';
import '../widgets/input_field.dart';
import '../widgets/message_bubble.dart';
import '../widgets/chatbot_welcome.dart';
import '../services/gemini_service.dart';
import '../services/history_manager.dart';
import '../models/chatbot_persona.dart';

class ChatScreen extends StatefulWidget {
  final BotPersona persona;
  final ChatHistory? existingHistory; // For resuming conversations
  
  const ChatScreen({
    super.key, 
    required this.persona,
    this.existingHistory,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  late List<ChatMessage> _messages;
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late BotConfig _config;
  String? _currentHistoryId;

  @override
  void initState() {
    super.initState();
    _config = botConfigs[widget.persona]!;
    
    // Load existing messages if resuming a conversation
    if (widget.existingHistory != null) {
      _messages = List.from(widget.existingHistory!.messages);
      _currentHistoryId = widget.existingHistory!.id;
    } else {
      _messages = [];
      _currentHistoryId = null;
    }
  }

  Future<void> _saveCurrentChat() async {
    if (_messages.isEmpty) return;
    
    final history = ChatHistory(
      id: _currentHistoryId ?? DateTime.now().millisecondsSinceEpoch.toString(),
      persona: widget.persona,
      mainTopic: _extractMainTopic(),
      timestamp: DateTime.now(),
      messages: _messages,
    );
    
    _currentHistoryId = history.id;
    await HistoryManager.saveHistory(history);
  }

  String _extractMainTopic() {
    final firstUserMessage = _messages.firstWhere(
      (msg) => msg.isUser,
      orElse: () => ChatMessage(text: 'New Chat', role: 'USER'),
    );
    
    String topic = firstUserMessage.text;
    if (topic.length > 50) {
      topic = '${topic.substring(0, 47)}...';
    }
    return topic;
  }

  void _sendMessage() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      // Add user message
      _messages.add(ChatMessage(text: text, role: 'USER'));
      // Add temporary typing bubble
      _messages.add(ChatMessage(text: 'Typing...', role: 'ASSISTANT'));
    });

    _controller.clear();

    // Scroll to bottom after sending
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });

    // Send full conversation to Gemini with persona
    final aiReply = await GeminiService.sendMultiTurnMessage(
      _messages.where((m) => m.text != 'Typing...').toList(),
      widget.persona, // Pass the persona to get specialized responses
    );

    setState(() {
      // Remove typing bubble
      _messages.removeLast();
      // Add AI response
      _messages.add(ChatMessage(text: aiReply, role: 'ASSISTANT'));
    });

    // Save chat after each exchange
    await _saveCurrentChat();

    // Scroll to bottom after AI response
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _config.backgroundColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: _config.primaryColor,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(_config.icon, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _config.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    _config.subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.white.withOpacity(0.9),
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Decorative header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: _config.primaryColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  // Persona-specific welcome bubble (only show if new chat)
                  if (widget.existingHistory == null) {
                    return WelcomeBubble(
                      text: _config.DisclaimerMessage,
                      color: _config.primaryColor,
                      icon: _config.icon,
                    );
                  } else {
                    return const SizedBox.shrink();
                  }
                }

                final message = _messages[index - 1];
                return MessageBubble(
                  message: message,
                  color: message.isUser 
                      ? _config.primaryColor 
                      : _config.assistantBubbleColor,
                );
              },
            ),
          ),

          // Input field with persona color
          ChatInput(
            controller: _controller,
            onSend: _sendMessage,
            hint: _config.inputHint,
            color: _config.primaryColor,
          ),
        ],
      ),
    );
  }
}
