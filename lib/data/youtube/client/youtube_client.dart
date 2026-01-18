import 'dart:convert';

import 'package:http/http.dart' as http;

import '../bootstrap/innertube_config.dart';

class YouTubeClient {
  final InnerTubeConfig config;
  final http.Client _client = http.Client();

  YouTubeClient({required this.config});

  static const _baseUrl = 'https://www.youtube.com/youtubei/v1';

  // ---------------------------------------------------------------------------
  // CORE REQUEST
  // ---------------------------------------------------------------------------

  Future<Map<String, dynamic>> _post(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    final uri = Uri.parse('$_baseUrl/$endpoint?key=${config.apiKey}');

    final response = await _client.post(
      uri,
      headers: {
        "User-Agent":
            "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_4) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/81.0.4044.129 Safari/537.36",
        "Accept":
            "text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,*/*;q=0.8",
        "Accept-Language": "en-US,en;q=0.9",
        'Content-Type': 'application/json',
        'X-Goog-Visitor-Id': config.visitorData,
      },
      body: jsonEncode({
        'context': {
          'client': {
            'clientName': config.clientName,
            'clientVersion': config.clientVersion,
            'hl': config.hl,
            'gl': config.gl,
          },
        },
        ...body,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception('YouTube InnerTube error ${response.statusCode}');
    }

    return jsonDecode(response.body) as Map<String, dynamic>;
  }

  /// Browse home / trending / channels
  Future<Map<String, dynamic>> browse({
    required String browseId,
    String? continuation,
  }) {
    return _post('browse', {
      'browseId': browseId,
      if (continuation != null) 'continuation': continuation,
    });
  }

  void dispose() {
    _client.close();
  }
}
