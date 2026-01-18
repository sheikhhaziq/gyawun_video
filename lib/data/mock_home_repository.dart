import '../domain/home_repository.dart';
import '../domain/video.dart';

class MockHomeRepository implements HomeRepository {
  @override
  Future<List<Video>> fetchRecommended() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return _generate('Recommended');
  }

  @override
  Future<List<Video>> fetchTrending() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return _generate('Trending');
  }

  List<Video> _generate(String prefix) {
    return List.generate(
      8,
      (i) => Video(
        id: '$prefix-$i',
        title: '$prefix Video #$i',
        channel: 'Channel $i',
        duration: '10:${i}0',
        thumbnailUrl: '',
      ),
    );
  }
}
