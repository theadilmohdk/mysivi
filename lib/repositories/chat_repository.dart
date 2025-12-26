import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mysivi/const/app_constants.dart';
import 'dart:math';

class ChatRepository {
  Future<String> fetchReceiverMessage() async {
    try {
      final random = Random();
      final response = await http.get(
        Uri.parse('${AppConstants.apiBaseUrl}/comments?limit=1&skip=${random.nextInt(100)}'),
      ).timeout(Duration(seconds: AppConstants.apiTimeout));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['comments'][0]['body'];
      } else {
        throw Exception('Failed to load message');
      }
    } catch (e) {
      throw Exception('Error fetching message: $e');
    }
  }

  Future<String> fetchWordMeaning(String word) async {
    try {
      final response = await http.get(
        Uri.parse('${AppConstants.dictionaryApiUrl}/$word'),
      ).timeout(Duration(seconds: AppConstants.apiTimeout));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is List && data.isNotEmpty) {
          final meanings = data[0]['meanings'];
          if (meanings is List && meanings.isNotEmpty) {
            final definitions = meanings[0]['definitions'];
            if (definitions is List && definitions.isNotEmpty) {
              return definitions[0]['definition'];
            }
          }
        }
      }
      return 'Definition not available for this word.';
    } catch (e) {
      return 'Definition not available for this word.';
    }
  }
}