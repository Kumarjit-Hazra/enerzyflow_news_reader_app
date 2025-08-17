import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  const String apiKey = 'dca27381768a4bed87f1d9aa160122f6';
  const String url = 'https://newsapi.org/v2/top-headlines?country=us&apiKey=$apiKey';
  
  print('Testing API key: $apiKey');
  print('URL: $url');
  
  try {
    final response = await http.get(Uri.parse(url));
    print('Status Code: ${response.statusCode}');
    print('Response Body: ${response.body}');
    
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['articles'] != null) {
        print('✅ API is working! Found ${data['articles'].length} articles');
      } else {
        print('❌ API response format issue');
      }
    } else if (response.statusCode == 401) {
      print('❌ Invalid API key');
    } else if (response.statusCode == 429) {
      print('❌ Rate limit exceeded');
    } else {
      print('❌ API error: ${response.statusCode}');
    }
  } catch (e) {
    print('❌ Network error: $e');
  }
}
