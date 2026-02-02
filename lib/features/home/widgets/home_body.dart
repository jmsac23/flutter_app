import 'package:flutter/material.dart';
import 'package:flutter_app/features/home/providers/home_provider.dart';
import 'package:flutter_app/features/home/widgets/bottom_tab_content/profile_tab.dart';
import 'package:flutter_app/features/home/widgets/home_navbar.dart';
import 'package:flutter_app/features/home/widgets/home_tab.dart';
import 'package:flutter_app/features/home/widgets/home_tab_content.dart';
import 'package:flutter_app/features/home/widgets/home_top_bar.dart';
import 'package:provider/provider.dart';

class HomeBody extends StatefulWidget {
  const HomeBody({super.key});

  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> {
  int _currentIndex = 0;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeProvider>().loadRedditFeed('philippines');
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody(),
      bottomNavigationBar: HomeBottomNavBar(
        currentIndex: _currentIndex,
        onChanged: (index) {
          if (index == 2) {
            _onCreatePressed();
            return;
          }

          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }

  // Controls what screen is shown per bottom tab
  Widget _buildBody() {
    switch (_currentIndex) {
      case 0:
        return DefaultTabController(
          length: 4,
          child: SafeArea(
            child: Column(
              children: [
                HomeTopBar(),
                const HomeCategoryTabs(),
                const SizedBox(height: 8),
                const Expanded(child: HomeTabContent()),
              ],
            ),
          ),
        );

      case 1:
        return const SafeArea(child: Center(child: Text('Videos Page')));

      case 3:
        return const SafeArea(child: Center(child: Text('Message Page')));

      case 4:
        return ProfileTab();

      default:
        return const SizedBox.shrink();
    }
  }

  void _onCreatePressed() {
    debugPrint('Create (+) pressed');
  }
}
