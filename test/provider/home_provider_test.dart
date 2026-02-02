import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_app/features/home/providers/home_provider.dart';

import '../mocks/mock_home_api_service.dart';

void main() {
  late HomeProvider provider;

  setUp(() {
    provider = HomeProvider(MockHomeApiService());
  });

  test('loads posts successfully', () async {
    await provider.loadRedditFeed('flutter');

    expect(provider.isLoading, isFalse);
    expect(provider.error, isNull);
    expect(provider.posts, isNotEmpty);
    expect(provider.posts.length, 1);
    expect(provider.posts.first['title'], 'Test Post');
  });
}
