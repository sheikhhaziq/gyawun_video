import 'video.dart';

abstract class HomeRepository {
  Future<List<Video>> fetchRecommended();
  Future<List<Video>> fetchTrending();
}
