import '../../domain/home_repository.dart';
import '../../domain/video.dart';

class HomeViewModel {
  final HomeRepository repository;

  HomeViewModel(this.repository);

  Future<HomeData> load() async {
    final recommended = await repository.fetchRecommended();
    final trending = await repository.fetchTrending();
    return HomeData(recommended: recommended, trending: trending);
  }
}

class HomeData {
  final List<Video> recommended;
  final List<Video> trending;

  const HomeData({required this.recommended, required this.trending});
}
