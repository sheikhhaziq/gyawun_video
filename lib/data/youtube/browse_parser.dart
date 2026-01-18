// import '../../domain/video.dart';
// import 'json_utils.dart';

// class BrowseParser {
//   List<Video> parseVideos(Map<String, dynamic> root) {
//     final videos = <Video>[];

//     void walk(dynamic node) {
//       if (node is Map<String, dynamic>) {
//         // Found a video renderer
//         if (node.containsKey('videoRenderer')) {
//           final video =
//               _parseVideo(node['videoRenderer'] as Map<String, dynamic>);
//           if (video != null) {
//             videos.add(video);
//           }
//         }

//         // Continue walking
//         for (final value in node.values) {
//           walk(value);
//         }
//       } else if (node is List) {
//         for (final item in node) {
//           walk(item);
//         }
//       }
//     }

//     walk(root);
//     return videos;
//   }

//   Video? _parseVideo(Map<String, dynamic> json) {
//     final id = json.string('videoId');
//     if (id == null) return null;

//     final title = _runsText(json.map('title'));
//     final channel = _runsText(
//       json
//           .map('ownerText')
//           ?.map('runs')
//           ?.firstOrNull as Map<String, dynamic>?,
//     );

//     final duration =
//         json.map('lengthText')?.string('simpleText') ?? '--:--';

//     final thumbnail = json
//         .map('thumbnail')
//         ?.list('thumbnails')
//         ?.lastOrNull?['url'] as String?;

//     if (title == null || channel == null || thumbnail == null) {
//       return null;
//     }

//     return Video(
//       id: id,
//       title: title,
//       channel: channel,
//       duration: duration,
//       thumbnailUrl: thumbnail,
//     );
//   }

//   String? _runsText(Map<String, dynamic>? node) {
//     final runs = node?.list('runs');
//     if (runs == null) return null;
//     return runs
//         .whereType<Map<String, dynamic>>()
//         .map((e) => e.string('text'))
//         .whereType<String>()
//         .join();
//   }
// }
