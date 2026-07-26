import 'package:flutter_test/flutter_test.dart';

import 'package:ai_news_reader/domain/entities/paper.dart';
import 'package:ai_news_reader/domain/entities/sort_option.dart';
import 'package:ai_news_reader/domain/repositories/paper_repository.dart';
import 'package:ai_news_reader/domain/usecases/get_papers.dart';

class _FakeRepository implements PaperRepository {
  final List<Paper> papers;
  _FakeRepository(this.papers);

  @override
  Future<List<Paper>> getPapers() async => papers;
}

Paper _paper({
  required String id,
  required String title,
  required int upvotes,
  required int comments,
  required DateTime published,
}) {
  return Paper(
    id: id,
    title: title,
    summary: '',
    upvotes: upvotes,
    comments: comments,
    publishedAt: published,
    authors: const [],
  );
}

void main() {
  final sample = [
    _paper(
      id: '1',
      title: 'Beta',
      upvotes: 5,
      comments: 2,
      published: DateTime(2024, 1, 1),
    ),
    _paper(
      id: '2',
      title: 'Alpha',
      upvotes: 20,
      comments: 10,
      published: DateTime(2024, 3, 1),
    ),
    _paper(
      id: '3',
      title: 'Gamma',
      upvotes: 1,
      comments: 30,
      published: DateTime(2024, 2, 1),
    ),
  ];

  late GetPapers usecase;

  setUp(() => usecase = GetPapers(_FakeRepository(sample)));

  test('newest sorts by publishedAt desc', () async {
    final result = await usecase(sort: SortOption.newest);
    expect(result.map((p) => p.id).toList(), ['2', '3', '1']);
  });

  test('most popular sorts by upvotes desc', () async {
    final result = await usecase(sort: SortOption.mostPopular);
    expect(result.map((p) => p.id).toList(), ['2', '1', '3']);
  });

  test('most discussed sorts by comments desc', () async {
    final result = await usecase(sort: SortOption.mostDiscussed);
    expect(result.map((p) => p.id).toList(), ['3', '2', '1']);
  });

  test('title A-Z sorts alphabetically', () async {
    final result = await usecase(sort: SortOption.titleAz);
    expect(result.map((p) => p.title).toList(), ['Alpha', 'Beta', 'Gamma']);
  });
}
