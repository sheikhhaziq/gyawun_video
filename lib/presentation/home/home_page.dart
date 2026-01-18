import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:gyawun_video/applications/home/home_view_model.dart';
import 'package:gyawun_video/data/youtube/youtube_home_repository.dart';
import 'package:gyawun_video/domain/video.dart';
import 'package:gyawun_video/presentation/widgets/search_field.dart';
import 'package:yaru/yaru.dart';

import 'home_section.dart';
import 'video_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final HomeViewModel _vm;

  @override
  void initState() {
    super.initState();
    _vm = HomeViewModel(YouTubeHomeRepository(GetIt.I()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: YaruWindowTitleBar(title: TitleBarSearchField()),
      body: FutureBuilder<HomeData>(
        future: _vm.load(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: YaruCircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Failed to load home data:${snapshot.error}'),
            );
          }

          final data = snapshot.data!;
          return _content(data);
        },
      ),
    );
  }

  Widget _content(HomeData data) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        HomeSection(
          title: 'Recommended',
          items: data.recommended.map(_toCard).toList(),
        ),
        const SizedBox(height: 32),
        HomeSection(
          title: 'Trending',
          items: data.trending.map(_toCard).toList(),
        ),
      ],
    );
  }

  VideoCard _toCard(Video v) {
    return VideoCard(
      title: v.title,
      channel: v.channel,
      duration: v.duration,
      thumbnailUrl: v.thumbnailUrl,
    );
  }
}
