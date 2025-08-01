import 'package:flutter/material.dart';
import '../services/news_service.dart';
import '../../data_model/news_article.dart';

class NewsProvider with ChangeNotifier {
  final NewsService _newsService = NewsService();
  List<NewsArticle> _articles = [];
  bool _isLoading = false;

  List<NewsArticle> get articles => _articles;
  bool get isLoading => _isLoading;

  Future<void> fetchNews({
    String? category,
    String? language,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await _newsService.getTopHeadlines(
        category: category,
        language: language,
      );

      if (response['status'] == 'ok') {
        _articles = (response['articles'] as List)
            .map((article) => NewsArticle.fromJson(article))
            .toList();
      } else {
        throw Exception('Failed to fetch news');
      }
    } catch (e) {
      debugPrint('Error fetching news: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchNews(String query) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await _newsService.searchNews(query);

      if (response['status'] == 'ok') {
        _articles = (response['articles'] as List)
            .map((article) => NewsArticle.fromJson(article))
            .toList();
      } else {
        throw Exception('Failed to search news');
      }
    } catch (e) {
      debugPrint('Error searching news: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
