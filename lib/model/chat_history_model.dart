import 'package:mysivi/model/user_model.dart';

class ChatHistoryModel {
  final UserModel user;
  final String lastMessage;
  final String time;
  final bool hasUnread;
  final int? unreadCount;

  ChatHistoryModel({
    required this.user,
    required this.lastMessage,
    required this.time,
    this.hasUnread = false,
    this.unreadCount,
  });
}