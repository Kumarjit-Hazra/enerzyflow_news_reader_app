import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/article.dart';

class NewsService {
  static const String _baseUrl = 'https://newsapi.org/v2';
  static const String _apiKey = 'dca27381768a4bed87f1d9aa160122f6';
  static const String _storageKey = 'cached_articles';

  // Fetch top headlines from API
  Future<List<Article>> fetchTopHeadlines({String? country = 'us'}) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/top-headlines?country=us&apiKey=$_apiKey'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        print('API Response: ${data.keys}'); // Debug: see what keys we have
        print('API Status: ${data['status']}'); // Debug: see API status
        print('API Total Results: ${data['totalResults']}'); // Debug: see total results
        
        // Check if the response contains articles
        if (data['articles'] == null) {
          print('❌ No articles key in response');
          throw Exception('Invalid API response format');
        }
        
        final articlesList = data['articles'] as List;
        print('📰 Raw articles count: ${articlesList.length}'); // Debug: see raw count
        
        final articles = articlesList
            .where((article) => article != null)
            .map((article) => Article.fromJson(article))
            .where((article) => article.title.isNotEmpty) // Filter out articles without titles
            .toList();
        
        print('✅ Processed articles count: ${articles.length}'); // Debug: see final count
        
        // Cache articles locally
        await _cacheArticles(articles);
        return articles;
      } else if (response.statusCode == 400) {
        print('❌ Bad Request - Response body: ${response.body}'); // Debug 400 error
        throw Exception('Bad request to API. Please check parameters.');
      } else if (response.statusCode == 401) {
        throw Exception('Invalid API key. Please check your configuration.');
      } else if (response.statusCode == 429) {
        throw Exception('API rate limit exceeded. Please try again later.');
      } else {
        print('❌ HTTP ${response.statusCode} - Response body: ${response.body}'); // Debug other errors
        throw Exception('Failed to load articles: ${response.statusCode}');
      }
    } catch (e) {
      print('API Error: $e'); // Add debugging
      // If API fails, try to load from cache
      final cachedArticles = await _loadCachedArticles();
      if (cachedArticles.isNotEmpty) {
        print('Loading ${cachedArticles.length} cached articles');
        return cachedArticles;
      }
      throw Exception('Failed to load articles: $e');
    }
  }

  // Search articles by keyword
  Future<List<Article>> searchArticles(String query) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/everything?q=$query&apiKey=$_apiKey'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        // Check if the response contains articles
        if (data['articles'] == null) {
          throw Exception('Invalid API response format');
        }
        
        final articles = (data['articles'] as List)
            .where((article) => article != null)
            .map((article) => Article.fromJson(article))
            .where((article) => article.title.isNotEmpty) // Filter out articles without titles
            .toList();
        
        return articles;
      } else if (response.statusCode == 401) {
        throw Exception('Invalid API key. Please check your configuration.');
      } else if (response.statusCode == 429) {
        throw Exception('API rate limit exceeded. Please try again later.');
      } else {
        throw Exception('Failed to search articles: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to search articles: $e');
    }
  }

  // Cache articles locally
  Future<void> _cacheArticles(List<Article> articles) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final articlesJson = articles.map((article) => article.toJson()).toList();
      await prefs.setString(_storageKey, json.encode(articlesJson));
    } catch (e) {
      // Log error silently in production
    }
  }

  // Load cached articles
  Future<List<Article>> _loadCachedArticles() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final articlesString = prefs.getString(_storageKey);
      if (articlesString != null) {
        final articlesJson = json.decode(articlesString) as List;
        return articlesJson.map((article) => Article.fromJson(article)).toList();
      }
    } catch (e) {
      // Log error silently in production
    }
    return [];
  }

  // Get cached articles (for offline viewing)
  Future<List<Article>> getCachedArticles() async {
    return await _loadCachedArticles();
  }
}
