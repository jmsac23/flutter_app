import 'package:flutter/material.dart';
import 'package:flutter_app/features/home/widgets/tab_content/for_you_tab.dart';

class HomeTabContent extends StatelessWidget {
  const HomeTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      children: [
        ForYouTab(),
        Center(child: Text('News')),
        Center(child: Text('Public Service')),
        Center(child: Text('Social')),
      ],
    );
  }
}
