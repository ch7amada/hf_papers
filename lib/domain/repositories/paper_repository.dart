import '../entities/paper.dart';

/// Contract the data layer must fulfil. Presentation depends on this, not on
/// any concrete HTTP implementation.
abstract class PaperRepository {
  /// Fetches the latest daily papers (AI news feed).
  Future<List<Paper>> getPapers();
}
