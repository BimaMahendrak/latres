import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/report_model.dart';

class ReportController {
  static const String _baseUrl = 'https://api.spaceflightnewsapi.net/v4';
  static const int _limit = 10;

  Future<ReportResponse> fetchReports({int offset = 0}) async {
    try {
      final url = Uri.parse(
        '$_baseUrl/reports/?format=json&limit=$_limit&offset=$offset',
      );
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return ReportResponse.fromJson(json);
      } else {
        throw Exception('Gagal mengambil data reports. Status: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}