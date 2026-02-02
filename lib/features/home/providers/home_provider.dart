import 'package:flutter/foundation.dart';
import '../data/home_api_service.dart';

class HomeProvider extends ChangeNotifier {
  final HomeApiService _api;

  HomeProvider(this._api);

  bool isLoading = false;
  String? error;
  List<Map<String, dynamic>> posts = [];

  Future<void> loadRedditFeed(String subreddit) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      posts = await _api.fetchPosts(subreddit);
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
