import '../../domain/video.dart';

class HomeRichGridParser {
  List<Video> parse(Map<String, dynamic> root) {
    final results = <Video>[];

    final tabs =
        root['contents']?['twoColumnBrowseResultsRenderer']?['tabs']
            as List<dynamic>?;

    if (tabs == null) return results;

    for (final tab in tabs) {
      final richGrid = tab['tabRenderer']?['content']?['richGridRenderer'];

      final items = richGrid?['contents'] as List<dynamic>?;
      if (items == null) continue;

      for (final item in items) {
        final lockup = item['richItemRenderer']?['content']?['lockupViewModel'];

        if (lockup == null) continue;

        final video = _parseLockup(lockup);
        if (video != null) {
          results.add(video);
        }
      }
    }

    return results;
  }

  Video? _parseLockup(Map<String, dynamic> json) {
    // --- ID ---
    final id = json['contentId'];
    if (id is! String) return null;

    // --- TITLE ---
    final title =
        json['metadata']?['lockupMetadataViewModel']?['title']?['content'];

    if (title is! String) return null;

    // --- CHANNEL ---
    final channel =
        json['metadata']?['lockupMetadataViewModel']?['metadata']?['contentMetadataViewModel']?['metadataRows']?[0]?['metadataParts']?[0]?['text']?['content'];

    if (channel is! String) return null;

    // --- THUMBNAIL ---
    final thumbs =
        json['contentImage']?['thumbnailViewModel']?['image']?['sources']
            as List<dynamic>?;

    if (thumbs == null || thumbs.isEmpty) return null;

    final thumbnailUrl = thumbs.last['url'];
    if (thumbnailUrl is! String) return null;

    // --- DURATION ---
    String duration = '--:--';
    final overlays =
        json['contentImage']?['thumbnailViewModel']?['overlays']
            as List<dynamic>?;

    if (overlays != null) {
      for (final o in overlays) {
        final badge =
            o['thumbnailOverlayBadgeViewModel']?['thumbnailBadges']?[0]?['thumbnailBadgeViewModel']?['text'];

        if (badge is String) {
          duration = badge;
          break;
        }
      }
    }

    return Video(
      id: id,
      title: title,
      channel: channel,
      duration: duration,
      thumbnailUrl: thumbnailUrl,
    );
  }
}
