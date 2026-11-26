import 'package:shared_preferences/shared_preferences.dart';

class CounterDb {
  static SharedPreferences? prefs;

  static String key = 'counter';

  // Get SharedPreferences
  static Future<SharedPreferences> getPrefs() async {
    if (prefs == null) {
      prefs = await SharedPreferences.getInstance();
    }

    return prefs!;
  }

  // Save Counter
  static Future<void> setCounter(int counter) async {
    final p = await getPrefs();

    await p.setInt(key, counter);
  }

  // Get Counter
  static Future<int> getCounter() async {
    final p = await getPrefs();

    return p.getInt(key) ?? 0;
  }
}