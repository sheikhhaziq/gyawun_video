// import 'dart:convert';
// import 'package:http/http.dart' as http;

// class YouTubeClient {
//   // ---- CONFIG ---------------------------------------------------------------

//   final String language; // e.g. "en", "ur"
//   final String region; // e.g. "US", "IN"
//   final String? visitorId;

//   // ---- CONSTANTS ------------------------------------------------------------

//   static const _apiKey =
//       'AIzaSyAO_FJ2SlqU8Q4STEHLGCilw_Y9_11qcW8'; // public YouTube WEB key
//   static const _baseUrl = 'https://www.youtube.com/youtubei/v1';

//   static const _clientName = 'WEB';

//   late final http.Client _http;
//   bool _initialized = false;

//   YouTubeClient({required this.language, required this.region, this.visitorId});

//   // ---------------------------------------------------------------------------
//   // INITIALIZATION
//   // ---------------------------------------------------------------------------

//   Future<void> initialize() async {
//     _http = http.Client();
//     _initialized = true;
//   }

//   String _getClientVersion() {
//     final DateTime now = DateTime.now();
//     final String year = now.year.toString();
//     final String month = now.month.toString().padLeft(2, '0');
//     final String day = now.day.toString().padLeft(2, '0');
//     final String date = year + month + day;
//     return '1.$date.01.00';
//   }

//   void close() {
//     _http.close();
//   }

//   void _ensureInitialized() {
//     if (!_initialized) {
//       throw StateError('YouTubeClient not initialized');
//     }
//   }

//   // ---------------------------------------------------------------------------
//   // CORE REQUEST
//   // ---------------------------------------------------------------------------

//   Future<Map<String, dynamic>> _post(
//     String endpoint,
//     Map<String, dynamic> body,
//   ) async {
//     _ensureInitialized();

//     final uri = Uri.parse('$_baseUrl/$endpoint?key=$_apiKey');

//     final response = await _http.post(
//       uri,
//       headers: {
//         'Content-Type': 'application/json',
//         'User-Agent': 'Mozilla/5.0',
//         if (visitorId != null) 'X-Goog-Visitor-Id': visitorId!,
//       },
//       body: jsonEncode({
//         'context': {
//           'client': {
//             'clientName': _clientName,
//             'clientVersion': _getClientVersion(),
//             'hl': language,
//             'gl': region,
//           },
//         },
//         ...body,
//       }),
//     );

//     if (response.statusCode != 200) {
//       throw Exception('YouTube InnerTube error ${response.statusCode}');
//     }

//     return jsonDecode(response.body) as Map<String, dynamic>;
//   }

//   // ---------------------------------------------------------------------------
//   // PUBLIC API
//   // ---------------------------------------------------------------------------

//   /// Search videos
//   Future<Map<String, dynamic>> search(String query, {String? continuation}) {
//     return _post('search', {
//       'query': query,
//       if (continuation != null) 'continuation': continuation,
//     });
//   }

//   /// Browse home / trending / channels
//   Future<Map<String, dynamic>> browse({
//     required String browseId,
//     String? continuation,
//   }) {
//     return _post('browse', {
//       'browseId': browseId,
//       if (continuation != null) 'continuation': continuation,
//     });
//   }

//   /// Video details
//   Future<Map<String, dynamic>> getVideoDetails(String videoId) {
//     return _post('player', {
//       'videoId': videoId,
//       'contentCheckOk': true,
//       'racyCheckOk': true,
//     });
//   }
// }
