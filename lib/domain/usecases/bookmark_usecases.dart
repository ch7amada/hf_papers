import '../entities/paper.dart';
import '../repositories/bookmark_repository.dart';

/// Bookmark-related use cases grouped for convenient injection.
class GetBookmarks {
  final BookmarkRepository repository;
  const GetBookmarks(this.repository);

  Future<List<Paper>> call() => repository.getBookmarks();
}

class ToggleBookmark {
  final BookmarkRepository repository;
  const ToggleBookmark(this.repository);

  /// Adds the paper if not saved, removes it otherwise. Returns the new state.
  Future<bool> call(Paper paper) async {
    final saved = await repository.isBookmarked(paper.id);
    if (saved) {
      await repository.removeBookmark(paper.id);
      return false;
    }
    await repository.addBookmark(paper);
    return true;
  }
}
