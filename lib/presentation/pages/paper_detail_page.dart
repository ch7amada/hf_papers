import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/constants/api_constants.dart';
import '../../core/theme/app_theme.dart';
import '../../domain/entities/paper.dart';
import '../providers/bookmark_provider.dart';
import '../widgets/meta_chip.dart';

/// Full detail view for a single news item.
class PaperDetailPage extends StatelessWidget {
  final Paper paper;

  const PaperDetailPage({super.key, required this.paper});

  Future<void> _openOnHuggingFace(BuildContext context) async {
    final uri = Uri.parse(ApiConstants.paperWebUrl(paper.id));
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open link.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight:
                paper.thumbnailUrl != null && paper.thumbnailUrl!.isNotEmpty
                ? 220
                : kToolbarHeight,
            pinned: true,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.black54,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  tooltip: 'Back',
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
              ),
            ),
            actions: [
              Consumer<BookmarkProvider>(
                builder: (context, bookmarks, _) {
                  final saved = bookmarks.isBookmarked(paper.id);
                  return Padding(
                    padding: const EdgeInsets.all(8),
                    child: DecoratedBox(
                      decoration: const BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        icon: Icon(
                          saved ? Icons.bookmark : Icons.bookmark_border,
                          color: saved
                              ? Theme.of(context).colorScheme.primary
                              : Colors.white,
                        ),
                        tooltip: saved ? 'Remove bookmark' : 'Bookmark',
                        onPressed: () => bookmarks.toggle(paper),
                      ),
                    ),
                  );
                },
              ),
            ],
            flexibleSpace:
                paper.thumbnailUrl != null && paper.thumbnailUrl!.isNotEmpty
                ? FlexibleSpaceBar(
                    background: CachedNetworkImage(
                      imageUrl: paper.thumbnailUrl!,
                      fit: BoxFit.cover,
                      errorWidget: (_, _, _) =>
                          Container(color: AppTheme.surfaceAlt),
                    ),
                  )
                : null,
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    paper.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      height: 1.25,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 18,
                    runSpacing: 8,
                    children: [
                      MetaChip(
                        icon: Icons.local_fire_department,
                        label: '${paper.upvotes} upvotes',
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      MetaChip(
                        icon: Icons.forum_outlined,
                        label: '${paper.comments} comments',
                      ),
                      MetaChip(
                        icon: Icons.schedule,
                        label: timeAgo(paper.publishedAt),
                      ),
                    ],
                  ),
                  if (paper.submittedBy != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      'Submitted by ${paper.submittedBy}',
                      style: TextStyle(
                        fontSize: 13,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                  const Divider(height: 32),
                  if (paper.authors.isNotEmpty) ...[
                    const _SectionTitle('Authors'),
                    const SizedBox(height: 8),
                    Text(
                      paper.authors.join(', '),
                      style: TextStyle(
                        fontSize: 14,
                        height: 1.5,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                  const _SectionTitle('Abstract'),
                  const SizedBox(height: 8),
                  Text(
                    paper.summary.isEmpty
                        ? 'No summary available.'
                        : paper.summary,
                    style: const TextStyle(fontSize: 15, height: 1.6),
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: () => _openOnHuggingFace(context),
                      icon: const Icon(Icons.open_in_new),
                      label: const Text('Read on HuggingFace'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.1,
        color: Theme.of(context).colorScheme.primary,
      ),
    );
  }
}
