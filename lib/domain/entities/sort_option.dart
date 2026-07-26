/// Ways the news feed can be ordered.
enum SortOption {
  newest('Newest'),
  oldest('Oldest'),
  mostPopular('Most Popular'),
  mostDiscussed('Most Discussed'),
  titleAz('Title A–Z');

  final String label;
  const SortOption(this.label);
}
