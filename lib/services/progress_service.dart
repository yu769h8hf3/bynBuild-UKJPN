import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProgressService extends ChangeNotifier {
  static const _completedKey = 'completed_ids_v1';
  static const _bookmarksKey = 'bookmark_ids_v1';
  static const _xpKey = 'total_xp_v1';
  static const _streakKey = 'streak_days_v1';
  static const _lastActiveKey = 'last_active_date_v1';
  static const _bestScorePrefix = 'best_score_';

  SharedPreferences? _prefs;
  final Set<String> _completedIds = {};
  final Set<String> _bookmarkIds = {};
  int _xp = 0;
  int _streak = 1;
  bool _initialized = false;

  bool get initialized => _initialized;
  int get xp => _xp;
  int get streak => _streak;
  Set<String> get completedIds => Set.unmodifiable(_completedIds);
  Set<String> get bookmarkIds => Set.unmodifiable(_bookmarkIds);

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _completedIds
      ..clear()
      ..addAll(_prefs?.getStringList(_completedKey) ?? []);
    _bookmarkIds
      ..clear()
      ..addAll(_prefs?.getStringList(_bookmarksKey) ?? []);
    _xp = _prefs?.getInt(_xpKey) ?? 0;
    _updateStreak();
    _initialized = true;
    notifyListeners();
  }

  void _updateStreak() {
    final now = DateTime.now();
    final todayStr = '${now.year}-${now.month}-${now.day}';
    final last = _prefs?.getString(_lastActiveKey);
    final savedStreak = _prefs?.getInt(_streakKey) ?? 1;

    if (last == null) {
      _streak = 1;
    } else if (last == todayStr) {
      _streak = savedStreak;
    } else {
      final parts = last.split('-').map(int.tryParse).toList();
      if (parts.length == 3 && parts.every((e) => e != null)) {
        final lastDate = DateTime(parts[0]!, parts[1]!, parts[2]!);
        final diff = DateTime(now.year, now.month, now.day).difference(lastDate).inDays;
        _streak = diff == 1 ? savedStreak + 1 : 1;
      } else {
        _streak = 1;
      }
    }
    _prefs?.setString(_lastActiveKey, todayStr);
    _prefs?.setInt(_streakKey, _streak);
  }

  bool isCompleted(String id) => _completedIds.contains(id);
  bool isBookmarked(String id) => _bookmarkIds.contains(id);

  Future<void> toggleCompleted(String id, {int xpReward = 10}) async {
    if (_completedIds.contains(id)) {
      _completedIds.remove(id);
    } else {
      _completedIds.add(id);
      _xp += xpReward;
    }
    await _prefs?.setStringList(_completedKey, _completedIds.toList());
    await _prefs?.setInt(_xpKey, _xp);
    notifyListeners();
  }

  Future<void> markCompleted(String id, {int xpReward = 10}) async {
    if (_completedIds.add(id)) {
      _xp += xpReward;
      await _prefs?.setStringList(_completedKey, _completedIds.toList());
      await _prefs?.setInt(_xpKey, _xp);
      notifyListeners();
    }
  }

  Future<void> addXp(int amount) async {
    _xp += amount;
    await _prefs?.setInt(_xpKey, _xp);
    notifyListeners();
  }

  Future<void> toggleBookmark(String id) async {
    if (_bookmarkIds.contains(id)) {
      _bookmarkIds.remove(id);
    } else {
      _bookmarkIds.add(id);
    }
    await _prefs?.setStringList(_bookmarksKey, _bookmarkIds.toList());
    notifyListeners();
  }

  int getBestScore(String key) => _prefs?.getInt('$_bestScorePrefix$key') ?? 0;

  Future<void> recordQuizScore(String key, int score) async {
    final prev = getBestScore(key);
    if (score > prev) {
      await _prefs?.setInt('$_bestScorePrefix$key', score);
      notifyListeners();
    }
  }

  double progressForPrefix(List<String> ids) {
    if (ids.isEmpty) return 0;
    final done = ids.where(_completedIds.contains).length;
    return done / ids.length;
  }

  int completedCount(List<String> ids) => ids.where(_completedIds.contains).length;
}
