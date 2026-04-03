import 'dart:convert';

import 'package:hive/hive.dart';

class CacheStore {
  CacheStore(this._box);

  final Box _box;

  static const _feedKey = 'feed_json_v1';
  static const _feedMetaKey = 'feed_meta_v1';

  Future<void> saveFeedJson(List<Map<String, dynamic>> items) async {
    await _box.put(_feedKey, jsonEncode(items));
    await _box.put(
      _feedMetaKey,
      {
        'saved_at': DateTime.now().toIso8601String(),
        'count': items.length,
      },
    );
  }

  List<Map<String, dynamic>>? loadFeedJson() {
    final raw = _box.get(_feedKey);
    if (raw is! String || raw.isEmpty) {
      return null;
    }

    final decoded = jsonDecode(raw);
    if (decoded is! List) {
      return null;
    }

    return decoded
        .whereType<Map>()
        .map((item) => item.map((key, value) => MapEntry(key.toString(), value)))
        .cast<Map<String, dynamic>>()
        .toList();
  }

  Map<String, dynamic>? feedMeta() {
    final meta = _box.get(_feedMetaKey);
    if (meta is Map) {
      return meta.map((key, value) => MapEntry(key.toString(), value));
    }
    return null;
  }
}
