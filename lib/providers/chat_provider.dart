import 'package:flutter/material.dart';
import 'package:mysivi/model/chat_message_model.dart';
import '../repositories/chat_repository.dart';

class ChatProvider extends ChangeNotifier {
  final ChatRepository _repository = ChatRepository();
  final Map<String, List<ChatMessageModel>> _userMessages = {};
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  List<ChatMessageModel> getMessagesForUser(String userId) {
    return _userMessages[userId] ?? [];
  }

  Future<void> loadInitialMessages(String userId) async {
    if (_userMessages[userId] != null && _userMessages[userId]!.isNotEmpty) {
      return;
    }

    _isLoading = true;
    notifyListeners();

    _userMessages[userId] = [];
    
    await fetchReceiverMessage(userId);
    await Future.delayed(const Duration(milliseconds: 500));
    await fetchReceiverMessage(userId);
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> fetchReceiverMessage(String userId) async {
    try {
      final message = await _repository.fetchReceiverMessage();
      
      if (_userMessages[userId] == null) {
        _userMessages[userId] = [];
      }
      
      _userMessages[userId]!.add(ChatMessageModel(
        text: message,
        isSender: false,
        timestamp: DateTime.now(),
      ));
      
      notifyListeners();
    } catch (e) {
      debugPrint('Error fetching receiver message: $e');
    }
  }

  void sendMessage(String userId, String text) {
    if (_userMessages[userId] == null) {
      _userMessages[userId] = [];
    }
    
    _userMessages[userId]!.add(ChatMessageModel(
      text: text,
      isSender: true,
      timestamp: DateTime.now(),
    ));
    
    notifyListeners();
    
    Future.delayed(const Duration(seconds: 1), () {
      fetchReceiverMessage(userId);
    });
  }

  Future<String> getWordMeaning(String word) async {
    return await _repository.fetchWordMeaning(word);
  }
}