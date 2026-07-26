import '../../domain/entities/paper.dart';
import '../../domain/repositories/paper_repository.dart';
import '../datasources/paper_remote_datasource.dart';

/// Concrete [PaperRepository] backed by the remote data source.
class PaperRepositoryImpl implements PaperRepository {
  final PaperRemoteDataSource remoteDataSource;

  const PaperRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Paper>> getPapers() {
    return remoteDataSource.fetchPapers();
  }
}
