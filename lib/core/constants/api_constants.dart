class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://huggingface.co';
  static const String dailyPapers = '$baseUrl/api/daily_papers';

  static String paperWebUrl(String id) => '$baseUrl/papers/$id';
}
