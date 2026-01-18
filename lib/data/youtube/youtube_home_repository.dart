import 'package:gyawun_video/data/youtube/client/youtube_client.dart';

import '../../domain/home_repository.dart';
import '../../domain/video.dart';
import 'home_rich_grid_parser.dart';

class YouTubeHomeRepository implements HomeRepository {
  final YouTubeClient client;
  final HomeRichGridParser _parser = HomeRichGridParser();

  YouTubeHomeRepository(this.client);

  @override
  Future<List<Video>> fetchRecommended() async {
    final json = await client.browse(browseId: 'FEwhat_to_watch');
    return _parser.parse(json);
  }

  @override
  Future<List<Video>> fetchTrending() async {
    final json = await client.browse(browseId: 'FEtrending');
    return _parser.parse(json);
  }
}
