import 'package:flutter/material.dart';

class VideoCard extends StatelessWidget {
  final String title;
  final String channel;
  final String duration;
  final String thumbnailUrl;

  const VideoCard({
    super.key,
    required this.title,
    required this.channel,
    required this.duration,
    required this.thumbnailUrl,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Thumbnail placeholder
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Card(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.network(thumbnailUrl, fit: BoxFit.cover),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 4),
          Text(channel, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
