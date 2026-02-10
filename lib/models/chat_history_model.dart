import '../models/chatbot_persona.dart';
import '../models/message_model.dart';

class ChatHistory {
  final String id;
  final BotPersona persona;
  final String mainTopic; // First user message or summary
  final DateTime timestamp;
  final List<ChatMessage> messages;

  ChatHistory({
    required this.id,
    required this.persona,
    required this.mainTopic,
    required this.timestamp,
    required this.messages,
  });

  // Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'persona': persona.toString(),
      'mainTopic': mainTopic,
      'timestamp': timestamp.toIso8601String(),
      'messages': messages
          .map((msg) => {
                'text': msg.text,
                'role': msg.role,
                'timestamp': msg.timestamp.toIso8601String(),
              })
          .toList(),
    };
  }

  // Create from JSON
  factory ChatHistory.fromJson(Map<String, dynamic> json) {
    return ChatHistory(
      id: json['id'],
      persona: BotPersona.values.firstWhere(
        (e) => e.toString() == json['persona'],
      ),
      mainTopic: json['mainTopic'],
      timestamp: DateTime.parse(json['timestamp']),
      messages: (json['messages'] as List)
          .map((msg) => ChatMessage(
                text: msg['text'],
                role: msg['role'],
                timestamp: DateTime.parse(msg['timestamp']),
              ))
          .toList(),
    );
  }

  String get formattedDate {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      final month = timestamp.month.toString().padLeft(2, '0');
      final day = timestamp.day.toString().padLeft(2, '0');
      return '${timestamp.year}-$month-$day';
    }
  }

  String get formattedTime {
    final hour = timestamp.hour.toString().padLeft(2, '0');
    final minute = timestamp.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}