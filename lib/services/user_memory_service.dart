import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class UserMemoryService {
  static String _key(String era) => 'user_memories_$era';

  static Future<List<Map<String, dynamic>>> load(String era) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_key(era));

    if (jsonString == null) return [];

    final List decoded = json.decode(jsonString);
    return decoded.cast<Map<String, dynamic>>();
  }

  static Future<void> save(
    String era,
    String title,
    String text,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final memories = await load(era);

    memories.add({
      'title': title,
      'text': text,
      'isUser': true,
    });

    prefs.setString(_key(era), json.encode(memories));
  }
}
