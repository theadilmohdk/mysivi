import 'package:flutter/material.dart';
import 'package:mysivi/const/app_colors.dart';
import 'package:mysivi/model/chat_history_model.dart';
import 'package:mysivi/model/user_model.dart';
import 'dart:math';

class UserProvider extends ChangeNotifier {
  final List<UserModel> _users = [];
  final List<ChatHistoryModel> _chatHistory = [];

  List<UserModel> get users => _users;
  List<ChatHistoryModel> get chatHistory => _chatHistory;

  UserProvider() {
    _initializeUsers();
    _initializeChatHistory();
  }

  void _initializeUsers() {
    _users.addAll([
      UserModel(id: '1', name: 'Alice Johnson', status: 'Online', color: Colors.purple),
      UserModel(id: '2', name: 'Bob Smith', status: '2 min ago', color: Colors.blue),
      UserModel(id: '3', name: 'Carol Williams', status: 'Online', color: Colors.teal),
      UserModel(id: '4', name: 'David Brown', status: '1 hour ago', color: Colors.green),
      UserModel(id: '5', name: 'Emma Davis', status: 'Online', color: Colors.pink),
      UserModel(id: '6', name: 'Frank Miller', status: '5 min ago', color: Colors.orange),
      UserModel(id: '7', name: 'Grace Wilson', status: 'Online', color: Colors.deepPurple),
      UserModel(id: '8', name: 'Henry Moore', status: 'Online', color: Colors.indigo),
    ]);
  }

  void _initializeChatHistory() {
    _chatHistory.addAll([
      ChatHistoryModel(
        user: _users[0],
        lastMessage: 'See you tomorrow!',
        time: '2 min ago',
        hasUnread: true,
        unreadCount: 3,
      ),
      ChatHistoryModel(
        user: _users[1],
        lastMessage: 'Thanks for the help',
        time: '10 min ago',
        hasUnread: false,
        unreadCount: 0,
      ),
      ChatHistoryModel(
        user: _users[2],
        lastMessage: 'Let\'s catch up soon',
        time: '1 hour ago',
        hasUnread: true,
        unreadCount: 1,
      ),
      ChatHistoryModel(
        user: _users[3],
        lastMessage: 'Got it, thanks!',
        time: '3 hours ago',
        hasUnread: false,
        unreadCount: 0,
      ),
      ChatHistoryModel(
        user: _users[4],
        lastMessage: 'Perfect, see you then',
        time: '5 hours ago',
        hasUnread: false,
        unreadCount: 0,
      ),
      ChatHistoryModel(
        user: _users[5],
        lastMessage: 'That sounds great',
        time: 'Yesterday',
        hasUnread: false,
        unreadCount: 0,
      ),
      ChatHistoryModel(
        user: _users[6],
        lastMessage: 'I\'ll check it out',
        time: 'Yesterday',
        hasUnread: true,
        unreadCount: 5,
      ),
      ChatHistoryModel(
        user: _users[7],
        lastMessage: 'Thanks for sharing',
        time: '2 days ago',
        hasUnread: false,
        unreadCount: 0,
      ),
          ChatHistoryModel(
        user: _users[7],
        lastMessage: 'Thanks for sharing',
        time: '2 days ago',
        hasUnread: false,
        unreadCount: 0,
      ),
          ChatHistoryModel(
        user: _users[7],
        lastMessage: 'Thanks for sharing',
        time: '2 days ago',
        hasUnread: false,
        unreadCount: 0,
      ),
          ChatHistoryModel(
        user: _users[7],
        lastMessage: 'Thanks for sharing',
        time: '2 days ago',
        hasUnread: false,
        unreadCount: 0,
      ),
          ChatHistoryModel(
        user: _users[7],
        lastMessage: 'Thanks for sharing',
        time: '2 days ago',
        hasUnread: false,
        unreadCount: 0,
      ),
    ]);
  }

  void addUser() {
    final random = Random();
    final names = ['Alex', 'Sam', 'Jordan', 'Taylor', 'Morgan', 'Casey', 'Riley', 'Avery'];
    final surnames = ['Smith', 'Johnson', 'Williams', 'Brown', 'Jones'];
    
    final newName = '${names[random.nextInt(names.length)]} ${surnames[random.nextInt(surnames.length)]}';
    
    final newUser = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: newName,
      status: 'Online',
      color: Colors.green,
    );
    
    _users.insert(0, newUser);
    notifyListeners();
  }

  UserModel? getUserById(String id) {
    try {
      return _users.firstWhere((user) => user.id == id);
    } catch (e) {
      return null;
    }
  }
}