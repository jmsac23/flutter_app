import 'dart:convert';
import 'package:http/http.dart' as http;

class HomeApiService {
  Future<List<Map<String, dynamic>>> fetchPosts(String subreddit) async {
    final response = await http.get(
      Uri.parse('https://www.reddit.com/r/$subreddit.json'),
      headers: {'User-Agent': 'flutter-app'},
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load Reddit posts');
    }

    final decoded = jsonDecode(response.body);
    final List children = decoded['data']['children'];

    return children.map<Map<String, dynamic>>((e) => e['data']).toList();
  }
}
