import 'dart:developer';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:openclaw_connect/config.dart';
import 'package:openclaw_connect/models/chat_model.dart';

class OpenclawService {
  // Connect to openclaw api and get response stream with history
  Stream<String> getResponseStream(List<Map<String, String>> messages) async* {
    final client = http.Client();
    try {
      final request = http.Request('POST', Uri.parse(openClawEndpoint));
      request.headers.addAll({
        'Authorization': 'Bearer $openClawAuthToken',
        'Content-Type': 'application/json',
        'x-openclaw-agent-id': 'main',
      });
      request.body = jsonEncode({
        "model": "openclaw",
        "stream": true,
        "messages": messages,
      });

      final response = await client.send(request);

      if (response.statusCode != 200) {
        yield 'Error: Server returned status code ${response.statusCode}';
        return;
      }

      await for (var line in response.stream
          .transform(utf8.decoder)
          .transform(const LineSplitter())) {
        if (line.startsWith('data: ')) {
          final data = line.substring(6).trim();
          if (data == '[DONE]') break;
          try {
            final json = chatResponseFromJson(data);
            if (json.choices.isNotEmpty) {
              final content = json.choices[0].delta.content;
              if (content != null && content.isNotEmpty) {
                yield content;
              }
            }
          } catch (e) {
            // Ignore malformed chunks or [DONE]
          }
        }
      }
    } catch (e) {
      log('Error in getResponseStream: $e');
      yield 'Error: $e';
    } finally {
      client.close();
    }
  }

  @Deprecated('Use getResponseStream instead')
  Future<String> getResponse(String prompt) async {
    final stream = getResponseStream([{"role": "user", "content": prompt}]);
    String fullContent = "";
    await for (var chunk in stream) {
      if (!chunk.startsWith('Error:')) {
        fullContent += chunk;
      } else {
        return chunk;
      }
    }
    return fullContent;
  }
}
