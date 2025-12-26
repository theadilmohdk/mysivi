class ChatMessageModel {
  final String text;
  final bool isSender;
  final DateTime timestamp;

  ChatMessageModel({
    required this.text,
    required this.isSender,
    required this.timestamp,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    return ChatMessageModel(
      text: json['text'],
      isSender: json['isSender'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'isSender': isSender,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}