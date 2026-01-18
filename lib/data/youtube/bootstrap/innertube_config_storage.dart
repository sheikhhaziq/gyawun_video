import 'package:shared_preferences/shared_preferences.dart';
import 'innertube_config.dart';

class InnerTubeConfigStorage {
  static const _key = 'innertube_config';
  final SharedPreferencesWithCache _prefs;

  InnerTubeConfigStorage(this._prefs);

  Future<void> save(InnerTubeConfig config) async {
    await _prefs.setString(_key, _encode(config));
  }

  InnerTubeConfig? load() {
    final raw = _prefs.getString(_key);
    if (raw == null) return null;
    return _decode(raw);
  }

  String _encode(InnerTubeConfig c) {
    return [
      c.apiKey,
      c.clientName,
      c.clientVersion,
      c.visitorData,
      c.hl,
      c.gl,
    ].join('|');
  }

  InnerTubeConfig _decode(String raw) {
    final parts = raw.split('|');
    return InnerTubeConfig(
      apiKey: parts[0],
      clientName: parts[1],
      clientVersion: parts[2],
      visitorData: parts[3],
      hl: parts[4],
      gl: parts[5],
    );
  }
}
