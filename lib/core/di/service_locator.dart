import 'package:get_it/get_it.dart';

import 'package:shared_preferences/shared_preferences.dart';

import '../../data/youtube/bootstrap/innertube_config_fetcher.dart';
import '../../data/youtube/bootstrap/innertube_config_storage.dart';

final sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  // External
  final prefs = await SharedPreferencesWithCache.create(
    cacheOptions: SharedPreferencesWithCacheOptions(),
  );

  sl.registerSingleton<SharedPreferencesWithCache>(prefs);

  // Bootstrap
  sl.registerLazySingleton(() => InnerTubeConfigFetcher());
  sl.registerLazySingleton(() => InnerTubeConfigStorage(sl()));

  await sl.allReady();
}
