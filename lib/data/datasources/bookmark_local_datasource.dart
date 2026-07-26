import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/paper_model.dart';

/// Persists bookmarked papers as JSON strings in shared_preferences.
abstract class BookmarkLocalDataSource {
  Future<List<PaperModel>> getBookmarks();
  Future<void> saveBookmarks(List<PaperModel> papers);
}

class BookmarkLocalDataSourceImpl implements BookmarkLocalDataSource {
  static const String _key = 'bookmarked_papers';
  final SharedPreferences prefs;

  const BookmarkLocalDataSourceImpl(this.prefs);

  @override
  Future<List<PaperModel>> getBookmarks() async {
    final raw = prefs.getStringList(_key) ?? const [];
    return raw
        .map((s) => PaperModel.fromStorageJson(
              jsonDecode(s) as Map<String, dynamic>,
            ))
        .toList();
  }

  @override
  Future<void> saveBookmarks(List<PaperModel> papers) async {
    final raw = papers.map((p) => jsonEncode(p.toStorageJson())).toList();
    await prefs.setStringList(_key, raw);
  }
}
