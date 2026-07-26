import 'package:flutter/foundation.dart';

import '../../core/error/exceptions.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/paper.dart';
import '../../domain/entities/sort_option.dart';
import '../../domain/usecases/get_papers.dart';

enum FeedStatus { initial, loading, success, error }

/// Presentation-layer state holder for the news feed.
class PaperProvider extends ChangeNotifier {
  final GetPapers getPapers;

  PaperProvider(this.getPapers);

  FeedStatus _status = FeedStatus.initial;
  List<Paper> _papers = const [];
  SortOption _sort = SortOption.newest;
  Failure? _failure;

  FeedStatus get status => _status;
  List<Paper> get papers => _papers;
  SortOption get sort => _sort;
  Failure? get failure => _failure;

  Future<void> load({bool showSpinner = true}) async {
    if (showSpinner) {
      _status = FeedStatus.loading;
      notifyListeners();
    }

    try {
      _papers = await getPapers(sort: _sort);
      _failure = null;
      _status = FeedStatus.success;
    } on NetworkException catch (e) {
      _failure = NetworkFailure(e.message);
      _status = FeedStatus.error;
    } on ServerException catch (e) {
      _failure = ServerFailure(e.message);
      _status = FeedStatus.error;
    } catch (_) {
      _failure = const ServerFailure();
      _status = FeedStatus.error;
    }
    notifyListeners();
  }

  Future<void> refresh() => load(showSpinner: false);

  void changeSort(SortOption option) {
    if (option == _sort) return;
    _sort = option;
    // Re-sort in place when we already have data; otherwise fetch.
    if (_status == FeedStatus.success) {
      load(showSpinner: false);
    } else {
      load();
    }
  }
}
