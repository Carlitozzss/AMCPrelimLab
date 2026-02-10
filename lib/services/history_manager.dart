import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/chat_history_model.dart';
import '../models/message_model.dart';
import '../models/chatbot_persona.dart';

class HistoryManager {
  static const String _storageKey = 'chat_histories';

  // Save a chat history
  static Future<void> saveHistory(ChatHistory history) async {
    final prefs = await SharedPreferences.getInstance();
    final histories = await getAllHistories();
    
    // Remove existing history with same ID if it exists
    histories.removeWhere((h) => h.id == history.id);
    
    // Add new/updated history
    histories.insert(0, history); // Add to beginning
    
    // Keep only last 50 histories
    if (histories.length > 50) {
      histories.removeRange(50, histories.length);
    }
    
    final jsonList = histories.map((h) => h.toJson()).toList();
    await prefs.setString(_storageKey, jsonEncode(jsonList));
  }

  // Get all chat histories
  static Future<List<ChatHistory>> getAllHistories() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonString = prefs.getString(_storageKey);
    
    if (jsonString == null) {
      return [];
    }
    
    try {
      final List<dynamic> jsonList = jsonDecode(jsonString);
      return jsonList.map((json) => ChatHistory.fromJson(json)).toList();
    } catch (e) {
      print('Error loading histories: $e');
      return [];
    }
  }

  // Delete a specific history
  static Future<void> deleteHistory(String id) async {
    final histories = await getAllHistories();
    histories.removeWhere((h) => h.id == id);
    
    final prefs = await SharedPreferences.getInstance();
    final jsonList = histories.map((h) => h.toJson()).toList();
    await prefs.setString(_storageKey, jsonEncode(jsonList));
  }

  // Create a new chat history
  static ChatHistory createNewHistory({
    required BotPersona persona,
    required List<ChatMessage> messages,
  }) {
    // Get main topic from first user message
    final firstUserMessage = messages.firstWhere(
      (msg) => msg.isUser,
      orElse: () => ChatMessage(text: 'New Chat', role: 'USER'),
    );
    
    // Truncate topic to 50 characters
    String mainTopic = firstUserMessage.text;
    if (mainTopic.length > 50) {
      mainTopic = '${mainTopic.substring(0, 47)}...';
    }
    
    return ChatHistory(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      persona: persona,
      mainTopic: mainTopic,
      timestamp: DateTime.now(),
      messages: messages,
    );
  }

  // Clear all history
  static Future<void> clearAllHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
  }
}