import '../entities/paper.dart';
import '../entities/sort_option.dart';
import '../repositories/paper_repository.dart';

/// Fetches papers and applies the requested ordering. Sorting lives in the
/// domain layer so it is independent of any UI or data source.
class GetPapers {
  final PaperRepository repository;

  const GetPapers(this.repository);

  Future<List<Paper>> call({SortOption sort = SortOption.newest}) async {
    final papers = await repository.getPapers();
    return _sort(papers, sort);
  }

  List<Paper> _sort(List<Paper> papers, SortOption sort) {
    final list = List<Paper>.from(papers);
    switch (sort) {
      case SortOption.newest:
        list.sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
      case SortOption.oldest:
        list.sort((a, b) => a.publishedAt.compareTo(b.publishedAt));
      case SortOption.mostPopular:
        list.sort((a, b) => b.upvotes.compareTo(a.upvotes));
      case SortOption.mostDiscussed:
        list.sort((a, b) => b.comments.compareTo(a.comments));
      case SortOption.titleAz:
        list.sort(
          (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()),
        );
    }
    return list;
  }
}
