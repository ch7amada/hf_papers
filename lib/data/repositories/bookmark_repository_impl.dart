import '../../domain/entities/paper.dart';
import '../../domain/repositories/bookmark_repository.dart';
import '../datasources/bookmark_local_datasource.dart';
import '../models/paper_model.dart';

/// [BookmarkRepository] backed by a local (shared_preferences) data source.
class BookmarkRepositoryImpl implements BookmarkRepository {
  final BookmarkLocalDataSource localDataSource;

  const BookmarkRepositoryImpl(this.localDataSource);

  @override
  Future<List<Paper>> getBookmarks() => localDataSource.getBookmarks();

  @override
  Future<void> addBookmark(Paper paper) async {
    final current = await localDataSource.getBookmarks();
    if (current.any((p) => p.id == paper.id)) return;
    current.insert(0, PaperModel.fromEntity(paper));
    await localDataSource.saveBookmarks(current);
  }

  @override
  Future<void> removeBookmark(String id) async {
    final current = await localDataSource.getBookmarks();
    current.removeWhere((p) => p.id == id);
    await localDataSource.saveBookmarks(current);
  }

  @override
  Future<bool> isBookmarked(String id) async {
    final current = await localDataSource.getBookmarks();
    return current.any((p) => p.id == id);
  }
}
