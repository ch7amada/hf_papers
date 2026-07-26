import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/paper_provider.dart';
import '../widgets/paper_card.dart';
import '../widgets/sort_selector.dart';
import 'paper_detail_page.dart';

/// Main feed screen showing the AI news list with sorting.
class NewsPage extends StatefulWidget {
  const NewsPage({super.key});

  @override
  State<NewsPage> createState() => _NewsPageState();
}

class _NewsPageState extends State<NewsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PaperProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI News'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Icon(
              Icons.hub,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ],
      ),
      body: Consumer<PaperProvider>(
        builder: (context, provider, _) {
          return Column(
            children: [
              const SizedBox(height: 4),
              SortSelector(
                selected: provider.sort,
                onChanged: provider.changeSort,
              ),
              const SizedBox(height: 4),
              Expanded(child: _buildBody(context, provider)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, PaperProvider provider) {
    switch (provider.status) {
      case FeedStatus.initial:
      case FeedStatus.loading:
        return const Center(child: CircularProgressIndicator());
      case FeedStatus.error:
        return _ErrorView(
          message: provider.failure?.message ?? 'Something went wrong.',
          onRetry: () => provider.load(),
        );
      case FeedStatus.success:
        if (provider.papers.isEmpty) {
          return const Center(child: Text('No news right now.'));
        }
        return RefreshIndicator(
          onRefresh: provider.refresh,
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            itemCount: provider.papers.length,
            separatorBuilder: (_, _) => const SizedBox(height: 14),
            itemBuilder: (context, index) {
              final paper = provider.papers[index];
              return PaperCard(
                paper: paper,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => PaperDetailPage(paper: paper),
                  ),
                ),
              );
            },
          ),
        );
    }
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off_rounded, size: 48),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
