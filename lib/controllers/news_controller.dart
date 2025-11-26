import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class NewsController {
  static const String _baseUrl = 'https://api.spaceflightnewsapi.net/v4';
  static const int _limit = 10;

  Future<NewsResponse> fetchNews({int offset = 0}) async {
    try {
      final url = Uri.parse(
        '$_baseUrl/articles/?format=json&limit=$_limit&offset=$offset',
      );
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return NewsResponse.fromJson(json);
      } else {
        throw Exception('Gagal mengambil data news. Status: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}