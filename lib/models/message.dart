enum MessageType { text, emoji }

class Message {
  final String id;
  final String text; // Content or Emoji char
  final MessageType type;
  final bool isMe;
  final String dpUrl;
  final String? hiddenMessage; // Nullable, only for incoming

  Message({
    required this.id,
    required this.text,
    required this.type,
    required this.isMe,
    required this.dpUrl,
    this.hiddenMessage,
  });
}
