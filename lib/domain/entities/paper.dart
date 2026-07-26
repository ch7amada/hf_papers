/// Core business entity representing a single AI news item (a daily paper).
class Paper {
  final String id;
  final String title;
  final String summary;
  final int upvotes;
  final int comments;
  final DateTime publishedAt;
  final List<String> authors;
  final String? thumbnailUrl;
  final String? submittedBy;

  const Paper({
    required this.id,
    required this.title,
    required this.summary,
    required this.upvotes,
    required this.comments,
    required this.publishedAt,
    required this.authors,
    this.thumbnailUrl,
    this.submittedBy,
  });
}
