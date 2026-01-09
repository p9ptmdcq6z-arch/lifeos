import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;

import 'openai_key.dart';
import 'lifeos_prompts.dart';
import 'lifeos_memory.dart';

class LifeOSAIStream {
  static const String _endpoint =
      'https://api.openai.com/v1/chat/completions';

  /// Stream de texte IA (mot par mot)
  static Stream<String> askStream(String userMessage) async* {
    LifeOSMemory.rememberShort(userMessage);

    final request = http.Request('POST', Uri.parse(_endpoint));

    request.headers.addAll({
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $openAiApiKey',
    });

    request.body = jsonEncode({
      'model': 'gpt-4o-mini',
      'stream': true,
      'temperature': 0.6,
      'messages': [
        {
          'role': 'system',
          'content':
              '$lifeOSSystemPrompt\n\nCONTEXTE:\n${LifeOSMemory.buildContext()}',
        },
        {
          'role': 'user',
          'content': userMessage,
        },
      ],
    });

    final response = await request.send();

    if (response.statusCode != 200) {
      final error = await response.stream.bytesToString();
      throw Exception('OpenAI Stream error: $error');
    }

    // Lecture du flux SSE
    await for (final chunk in response.stream.transform(utf8.decoder)) {
      final lines = chunk.split('\n');

      for (final line in lines) {
        if (!line.startsWith('data: ')) continue;

        final data = line.replaceFirst('data: ', '').trim();
        if (data == '[DONE]') return;

        try {
          final json = jsonDecode(data);
          final delta = json['choices'][0]['delta'];

          if (delta != null && delta['content'] != null) {
            yield delta['content'];
          }
        } catch (_) {
          // Ignore les fragments incomplets
        }
      }
    }
  }
}
