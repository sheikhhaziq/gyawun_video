import 'package:flutter/material.dart';
import 'package:gyawun_video/l10n/app_localizations.dart';

import '../home/video_card.dart';
import 'search_empty.dart';

class SearchPage extends StatelessWidget {
  final String query;

  const SearchPage({super.key, required this.query});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (query.trim().isEmpty) {
      return const SearchEmptyState();
    }

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${l10n.navSearch}: "$query"',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 24),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 16,
                mainAxisSpacing: 24,
                childAspectRatio: 16 / 12,
              ),
              itemCount: 12,
              itemBuilder: (context, index) {
                return VideoCard(
                  title: 'Result Video #$index',
                  channel: 'Channel Name',
                  duration: '10:${index}0',
                  thumbnailUrl: "",
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
