import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../core/constants/api_constants.dart';
import '../../core/error/exceptions.dart';
import '../models/paper_model.dart';

/// Remote data source that talks to the HuggingFace daily papers endpoint.
abstract class PaperRemoteDataSource {
  Future<List<PaperModel>> fetchPapers({int limit});
}

class PaperRemoteDataSourceImpl implements PaperRemoteDataSource {
  final http.Client client;

  const PaperRemoteDataSourceImpl(this.client);

  @override
  Future<List<PaperModel>> fetchPapers({int limit = 100}) async {
    final uri = Uri.parse('${ApiConstants.dailyPapers}?limit=$limit');
    try {
      final response = await client
          .get(uri, headers: {'Accept': 'application/json'})
          .timeout(const Duration(seconds: 20));

      if (response.statusCode != 200) {
        throw ServerException('HTTP ${response.statusCode}');
      }

      final decoded = jsonDecode(response.body);
      if (decoded is! List) {
        throw const ServerException('Unexpected response format');
      }

      return decoded
          .whereType<Map<String, dynamic>>()
          .map(PaperModel.fromJson)
          .where((p) => p.id.isNotEmpty)
          .toList();
    } on TimeoutException {
      throw const NetworkException('Request timed out');
    } on http.ClientException {
      throw const NetworkException();
    } on FormatException {
      throw const ServerException('Failed to parse response');
    }
  }
}
