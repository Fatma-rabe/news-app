import 'dart:convert';
import 'package:http/http.dart' as http;

class NewsService {
  static const String _baseUrl = 'https://newsapi.org/v2';
  static const String _apiKey = '1a58890e2b2d4974a5be35dd9b243183';

  Future<Map<String, dynamic>> getTopHeadlines({
    String? category,
    String? language,
    String? country = 'us',
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/top-headlines?'
            'country=$country&'
            'category=${category ?? 'general'}&'
            'language=${language ?? 'en'}&'
            'apiKey=$_apiKey'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['status'] == 'ok' && data['totalResults'] > 0) {
          return data;
        } else {
          throw Exception('No news found for the selected category');
        }
      } else {
        throw Exception('Failed to load news: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching news: $e');
    }
  }

  Future<Map<String, dynamic>> searchNews(String query) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/everything?'
            'q=$query&'
            'sortBy=publishedAt&'
            'apiKey=$_apiKey'),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to search news: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error searching news: $e');
    }
  }
}
