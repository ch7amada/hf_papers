import '../entities/paper.dart';

/// Contract for persisting bookmarked papers locally.
abstract class BookmarkRepository {
  Future<List<Paper>> getBookmarks();
  Future<void> addBookmark(Paper paper);
  Future<void> removeBookmark(String id);
  Future<bool> isBookmarked(String id);
}
