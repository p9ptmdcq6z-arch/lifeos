import 'dart:convert';

import 'package:http/http.dart' as http;

import 'openai_key.dart';
import 'lifeos_memory.dart';
import 'lifeos_prompts.dart';

class LifeOSAI {
  static const String _endpoint =
      'https://api.openai.com/v1/chat/completions';

  static Future<String> ask(String userMessage) async {
    // ✅ TEST TEMPORAIRE (tu pourras enlever après)
    print('OPENAI KEY LENGTH = ${openAiApiKey.length}');

    // Mémoire courte
    LifeOSMemory.rememberShort(userMessage);

    final response = await http.post(
      Uri.parse(_endpoint),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $openAiApiKey',
      },
      body: jsonEncode({
        'model': 'gpt-4o-mini',
        'messages': [
          {
            'role': 'system',
            'content':
                lifeOSSystemPrompt +
                '\n\nCONTEXTE UTILISATEUR:\n${LifeOSMemory.buildContext()}',
          },
          {
            'role': 'user',
            'content': userMessage,
          },
        ],
        'temperature': 0.6,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception(
        'OpenAI error ${response.statusCode}: ${response.body}',
      );
    }

    final data = jsonDecode(response.body);
    return data['choices'][0]['message']['content'];
  }
}
