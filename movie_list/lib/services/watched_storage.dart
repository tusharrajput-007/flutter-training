import 'package:shared_preferences/shared_preferences.dart';

class WatchedStorage {
  static const _key = 'watched_movie_ids';

  Future<List<String>> getWatchedIds() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key) ?? [];
  }

  Future<void> saveWatchedIds(List<String> ids) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, ids);
  }
}
