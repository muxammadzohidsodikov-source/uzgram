class ConversationModel {
  const ConversationModel({
    required this.id,
    required this.title,
    required this.isGroup,
    this.lastMessage,
    this.unreadCount = 0,
    this.isTyping = false,
    this.isOnline = false,
  });

  final String id;
  final String title;
  final bool isGroup;
  final String? lastMessage;
  final int unreadCount;
  final bool isTyping;
  final bool isOnline;
}

