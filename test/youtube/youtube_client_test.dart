import 'package:gyawun_video/data/youtube/bootstrap/innertube_config_fetcher.dart';
import 'package:test/test.dart';
import 'package:gyawun_video/data/youtube/youtube_client.dart';

void main() {
  test(
    'YouTubeClient browse returns JSON',
    () async {
      final client = YouTubeClient(language: 'en', region: 'US');

      await client.initialize();

      final json = await client.browse(browseId: 'FEwhat_to_watch');
      print(json);
      // expect(json, isA<Map<String, dynamic>>());
      // expect(json.containsKey('contents'), true);

      client.close();
    },
    timeout: const Timeout(Duration(seconds: 10)),
  );
  test('get youtube data', () async {
    final iclient = InnerTubeConfigFetcher();
    final data = await iclient.fetch();
    print(data.apiKey);
  });
}
