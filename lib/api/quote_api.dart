import 'dart:convert';
import 'package:http/http.dart' as http;

class QuoteApi {
  static Future<Map<String, String>> getQuote() async {
    final url = Uri.parse(
      'https://random-quotes-freeapi.vercel.app/api/random',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return {'quote': data['quote'], 'author': data['author']};
    } else {
      throw Exception('Failed to load quote: ${response.statusCode}');
    }
  }
}
