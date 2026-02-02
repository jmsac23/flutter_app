import 'package:flutter/material.dart';
import 'package:flutter_app/core/constants/font_manager.dart';

class HomeCategoryTabs extends StatelessWidget {
  const HomeCategoryTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return TabBar(
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      padding: EdgeInsets.zero,
      labelColor: const Color.fromRGBO(30, 64, 175, 1),
      unselectedLabelColor: const Color.fromRGBO(100, 116, 139, 1),
      indicatorColor: const Color.fromRGBO(30, 64, 175, 1),
      indicatorWeight: 3,
      labelStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      unselectedLabelStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeightManager.medium,
      ),
      tabs: [
        Tab(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/icons/fire.png', width: 18, height: 18),
              const SizedBox(width: 6),
              const Text('For you'),
            ],
          ),
        ),

        Tab(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/icons/news.png', width: 18, height: 18),
              const SizedBox(width: 6),
              const Text('News'),
            ],
          ),
        ),

        Tab(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/icons/service.png', width: 18, height: 18),
              const SizedBox(width: 6),
              const Text('Public Service'),
            ],
          ),
        ),

        Tab(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset('assets/icons/social.png', width: 18, height: 18),
              const SizedBox(width: 6),
              const Text('Social'),
            ],
          ),
        ),
      ],
    );
  }
}
