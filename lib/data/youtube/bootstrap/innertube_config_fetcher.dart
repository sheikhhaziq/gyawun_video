import 'dart:convert';

import 'package:gyawun_video/data/youtube/bootstrap/innertube_config.dart';
import 'package:http/http.dart' as http;

class InnerTubeConfigFetcher {
  InnerTubeConfigFetcher();

  Future<InnerTubeConfig> fetch() async {
    final html = await http.get(Uri.parse("https://youtube.com"));
    final match = RegExp(
      r'ytcfg\.set\((\{.*?\})\);',
      dotAll: true,
    ).firstMatch(html.body);

    if (match == null) {
      throw Exception('ytcfg.set not found in HTML');
    }

    final jsonText = match.group(1)!;

    final cfg = await jsonDecode(jsonText) as Map<String, dynamic>;
    return InnerTubeConfig(
      apiKey: cfg['INNERTUBE_API_KEY'],
      clientName: cfg['INNERTUBE_CLIENT_NAME'],
      clientVersion: cfg['INNERTUBE_CLIENT_VERSION'],
      visitorData: cfg['VISITOR_DATA'],
      hl: cfg['HL'],
      gl: cfg['GL'],
    );
  }
}
