import 'package:flutter/foundation.dart';

import '../../domain/entities/paper.dart';
import '../../domain/usecases/bookmark_usecases.dart';

/// Holds the set of bookmarked papers and exposes toggle/query helpers.
class BookmarkProvider extends ChangeNotifier {
  final GetBookmarks getBookmarks;
  final ToggleBookmark toggleBookmark;

  BookmarkProvider({required this.getBookmarks, required this.toggleBookmark});

  List<Paper> _bookmarks = const [];
  bool _loading = false;

  List<Paper> get bookmarks => _bookmarks;
  bool get loading => _loading;

  bool isBookmarked(String id) => _bookmarks.any((p) => p.id == id);

  Future<void> load() async {
    _loading = true;
    notifyListeners();
    _bookmarks = await getBookmarks();
    _loading = false;
    notifyListeners();
  }

  Future<void> toggle(Paper paper) async {
    await toggleBookmark(paper);
    _bookmarks = await getBookmarks();
    notifyListeners();
  }
}
