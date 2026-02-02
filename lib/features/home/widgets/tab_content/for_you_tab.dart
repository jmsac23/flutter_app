import 'package:flutter/material.dart';
import 'package:flutter_app/features/home/providers/home_provider.dart';
import 'package:provider/provider.dart';

class ForYouTab extends StatelessWidget {
  const ForYouTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeProvider>(
      builder: (context, provider, _) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (provider.error != null) {
          return Center(child: Text(provider.error!));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: provider.posts.length,
          itemBuilder: (context, index) {
            final post = provider.posts[index];

            final imageUrl = post['url_overridden_by_dest'];
            final hasImage =
                imageUrl != null &&
                (imageUrl.endsWith('.jpg') ||
                    imageUrl.endsWith('.png') ||
                    imageUrl.endsWith('.jpeg'));

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post['title'] ?? '',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 8),

                if (hasImage)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      imageUrl,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    Text(
                      'by ${post['author']}',
                      style: const TextStyle(fontSize: 12),
                    ),
                    const SizedBox(width: 12),
                    Text('⬆ ${post['ups']}'),
                    const SizedBox(width: 12),
                    Text('💬 ${post['num_comments']}'),
                  ],
                ),

                const Divider(height: 32),
              ],
            );
          },
        );
      },
    );
  }
}
