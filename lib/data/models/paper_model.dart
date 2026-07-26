import '../../domain/entities/paper.dart';

/// Data Transfer Object that maps the HuggingFace daily_papers JSON into the
/// [Paper] domain entity.
class PaperModel extends Paper {
  const PaperModel({
    required super.id,
    required super.title,
    required super.summary,
    required super.upvotes,
    required super.comments,
    required super.publishedAt,
    required super.authors,
    super.thumbnailUrl,
    super.submittedBy,
  });

  factory PaperModel.fromJson(Map<String, dynamic> json) {
    final paper = (json['paper'] as Map<String, dynamic>?) ?? const {};

    final rawAuthors = (paper['authors'] as List<dynamic>?) ?? const [];
    final authors = rawAuthors
        .map((a) => (a as Map<String, dynamic>)['name']?.toString() ?? '')
        .where((name) => name.isNotEmpty)
        .toList();

    final submittedBy =
        (json['submittedBy'] as Map<String, dynamic>?)?['fullname']?.toString();

    return PaperModel(
      id: paper['id']?.toString() ?? '',
      title: (json['title'] ?? paper['title'] ?? '').toString().trim(),
      summary: (json['summary'] ?? paper['summary'] ?? '').toString().trim(),
      upvotes: _asInt(paper['upvotes']),
      comments: _asInt(json['numComments']),
      publishedAt: _asDate(json['publishedAt'] ?? paper['publishedAt']),
      authors: authors,
      thumbnailUrl: json['thumbnail']?.toString(),
      submittedBy: submittedBy,
    );
  }

  /// Builds a model from a domain entity (used when bookmarking).
  factory PaperModel.fromEntity(Paper p) => PaperModel(
    id: p.id,
    title: p.title,
    summary: p.summary,
    upvotes: p.upvotes,
    comments: p.comments,
    publishedAt: p.publishedAt,
    authors: p.authors,
    thumbnailUrl: p.thumbnailUrl,
    submittedBy: p.submittedBy,
  );

  /// Flat JSON used for local persistence (shared_preferences).
  Map<String, dynamic> toStorageJson() => {
    'id': id,
    'title': title,
    'summary': summary,
    'upvotes': upvotes,
    'comments': comments,
    'publishedAt': publishedAt.toIso8601String(),
    'authors': authors,
    'thumbnailUrl': thumbnailUrl,
    'submittedBy': submittedBy,
  };

  /// Reconstructs a model from [toStorageJson].
  factory PaperModel.fromStorageJson(Map<String, dynamic> json) => PaperModel(
    id: json['id']?.toString() ?? '',
    title: json['title']?.toString() ?? '',
    summary: json['summary']?.toString() ?? '',
    upvotes: _asInt(json['upvotes']),
    comments: _asInt(json['comments']),
    publishedAt: _asDate(json['publishedAt']),
    authors:
        (json['authors'] as List<dynamic>?)?.map((e) => e.toString()).toList() ??
        const [],
    thumbnailUrl: json['thumbnailUrl']?.toString(),
    submittedBy: json['submittedBy']?.toString(),
  );

  static int _asInt(dynamic value) {
    if (value is int) return value;
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static DateTime _asDate(dynamic value) {
    return DateTime.tryParse(value?.toString() ?? '')?.toLocal() ??
        DateTime.fromMillisecondsSinceEpoch(0);
  }
}
