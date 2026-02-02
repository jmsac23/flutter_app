import 'package:flutter/material.dart';

class HomeBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onChanged;

  const HomeBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onChanged,
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color.fromRGBO(255, 255, 255, 1),
        selectedItemColor: const Color.fromRGBO(30, 64, 175, 1),
        unselectedItemColor: const Color.fromRGBO(148, 163, 184, 1),
        showUnselectedLabels: true,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/icons/home.png',
              width: 24,
              height: 24,
              color: currentIndex == 0
                  ? const Color.fromRGBO(30, 64, 175, 1)
                  : const Color.fromRGBO(148, 163, 184, 1),
            ),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/icons/video.png',
              width: 24,
              height: 24,
              color: currentIndex == 1
                  ? const Color.fromRGBO(30, 64, 175, 1)
                  : const Color.fromRGBO(148, 163, 184, 1),
            ),
            label: 'Videos',
          ),

          BottomNavigationBarItem(
            icon: Padding(
              padding: const EdgeInsets.only(top: 15),
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color.fromRGBO(30, 64, 175, 1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.add, color: Colors.white),
              ),
            ),
            label: '',
          ),

          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/icons/email.png',
              width: 24,
              height: 24,
              color: currentIndex == 3
                  ? const Color.fromRGBO(30, 64, 175, 1)
                  : const Color.fromRGBO(148, 163, 184, 1),
            ),
            label: 'Message',
          ),
          BottomNavigationBarItem(
            icon: Image.asset(
              'assets/icons/user.png',
              width: 24,
              height: 24,
              color: currentIndex == 4
                  ? const Color.fromRGBO(30, 64, 175, 1)
                  : const Color.fromRGBO(148, 163, 184, 1),
            ),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}
