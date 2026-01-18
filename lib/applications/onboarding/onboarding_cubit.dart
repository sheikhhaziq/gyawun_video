import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/youtube/bootstrap/innertube_config_fetcher.dart';
import '../../data/youtube/bootstrap/innertube_config_storage.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  final InnerTubeConfigFetcher fetcher;
  final InnerTubeConfigStorage storage;

  OnboardingCubit(this.fetcher, this.storage) : super(OnboardingInitial());

  Future<void> start() async {
    emit(OnboardingLoading());
    try {
      final config = await fetcher.fetch();
      await storage.save(config);
      emit(OnboardingSuccess());
    } catch (e) {
      emit(OnboardingFailure(e.toString()));
    }
  }
}
