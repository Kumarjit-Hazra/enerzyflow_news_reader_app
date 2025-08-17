import 'dart:convert';
import 'package:http/http.dart' as http;
import 'lib/models/article.dart';

void main() async {
  print('🧪 Testing NewsService logic...');
  
  const String apiKey = 'dca27381768a4bed87f1d9aa160122f6';
  const String url = 'https://newsapi.org/v2/top-headlines?country=us&apiKey=$apiKey';
  
  try {
    print('📡 Making API request...');
    final response = await http.get(Uri.parse(url));
    print('📊 Status Code: ${response.statusCode}');
    
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      print('🔑 Response keys: ${data.keys}');
      
      if (data['articles'] != null) {
        final articlesList = data['articles'] as List;
        print('📰 Raw articles count: ${articlesList.length}');
        
        // Test Article.fromJson
        final articles = articlesList
            .where((article) => article != null)
            .map((article) => Article.fromJson(article))
            .where((article) => article.title.isNotEmpty)
            .toList();
        
        print('✅ Processed articles count: ${articles.length}');
        
        if (articles.isNotEmpty) {
          print('📝 First article title: ${articles.first.title}');
          print('📝 First article description: ${articles.first.description}');
        }
      } else {
        print('❌ No articles key in response');
      }
    } else {
      print('❌ API error: ${response.statusCode}');
    }
  } catch (e) {
    print('💥 Error: $e');
  }
}
