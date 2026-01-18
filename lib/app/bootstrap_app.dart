import 'package:flutter/material.dart';
import 'package:gyawun_video/data/youtube/bootstrap/innertube_config.dart';
import 'package:gyawun_video/presentation/shell/app_shell.dart';

import '../core/di/service_locator.dart';
import '../data/youtube/bootstrap/innertube_config_storage.dart';
import '../data/youtube/client/youtube_client.dart';
import 'app.dart';
import '../presentation/onboarding/onboarding_page.dart';

class BootstrapApp extends StatelessWidget {
  const BootstrapApp({super.key});

  @override
  Widget build(BuildContext context) {
    final storage = sl<InnerTubeConfigStorage>();
    final config = storage.load();

    if (config != null) {
      _registerYouTubeClientIfNeeded(config);
      return const App(home: AppShell());
    }

    return const App(home: OnboardingPage());
  }

  void _registerYouTubeClientIfNeeded(InnerTubeConfig config) {
    if (sl.isRegistered<YouTubeClient>()) return;

    sl.registerSingleton(YouTubeClient(config: config));
  }
}
