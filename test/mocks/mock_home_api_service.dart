import 'package:flutter_app/features/home/data/home_api_service.dart';

class MockHomeApiService extends HomeApiService {
  @override
  Future<List<Map<String, dynamic>>> fetchPosts(String subreddit) async {
    return [
      {'title': 'Test Post', 'author': 'tester'},
    ];
  }
}
