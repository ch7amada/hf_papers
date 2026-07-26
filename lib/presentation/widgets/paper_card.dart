import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/entities/paper.dart';
import '../providers/bookmark_provider.dart';
import 'meta_chip.dart';

/// Card representing a single news item in the feed.
class PaperCard extends StatelessWidget {
  final Paper paper;
  final VoidCallback onTap;

  const PaperCard({super.key, required this.paper, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (paper.thumbnailUrl != null && paper.thumbnailUrl!.isNotEmpty)
              AspectRatio(
                aspectRatio: 16 / 9,
                child: CachedNetworkImage(
                  imageUrl: paper.thumbnailUrl!,
                  fit: BoxFit.cover,
                  placeholder: (_, _) =>
                      Container(color: AppTheme.surfaceAlt),
                  errorWidget: (_, _, _) => Container(
                    color: AppTheme.surfaceAlt,
                    child: const Icon(Icons.article_outlined, size: 40),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    paper.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      height: 1.25,
                    ),
                  ),
                  if (paper.authors.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      paper.authors.take(3).join(', ') +
                          (paper.authors.length > 3 ? ' +more' : ''),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  Text(
                    paper.summary,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.4,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      MetaChip(
                        icon: Icons.local_fire_department,
                        label: compactCount(paper.upvotes),
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(width: 16),
                      MetaChip(
                        icon: Icons.forum_outlined,
                        label: compactCount(paper.comments),
                      ),
                      const Spacer(),
                      MetaChip(
                        icon: Icons.schedule,
                        label: timeAgo(paper.publishedAt),
                      ),
                      const SizedBox(width: 8),
                      Consumer<BookmarkProvider>(
                        builder: (context, bookmarks, _) {
                          final saved = bookmarks.isBookmarked(paper.id);
                          return InkWell(
                            onTap: () => bookmarks.toggle(paper),
                            borderRadius: BorderRadius.circular(20),
                            child: Padding(
                              padding: const EdgeInsets.all(4),
                              child: Icon(
                                saved
                                    ? Icons.bookmark
                                    : Icons.bookmark_border,
                                size: 20,
                                color: saved
                                    ? Theme.of(context).colorScheme.primary
                                    : AppTheme.textSecondary,
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
