import 'package:_3dtoycad/screens/dashboard.dart';
import 'package:_3dtoycad/screens/pay_wall_screen.dart';
import 'package:flutter/material.dart';
import 'editor_screen.dart';

/// Root screen that holds the PageView linking all 3 screens.
/// Uses a PageController so any screen can programmatically navigate to another.
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  final PageController _pageController = PageController(initialPage: 0);
  int _currentPage = 0;

  void _goToPage(int page) {
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _currentPage = index),
            children: [
              DashboardScreen(onNavigate: _goToPage),
              EditorScreen(onNavigate: _goToPage),
              PaywallScreen(onNavigate: _goToPage),
            ],
          ),
          // Page indicator dots at the bottom
          Positioned(
            bottom: 8,
            left: 0,
            right: 0,
            child: _PageIndicator(currentPage: _currentPage, total: 3),
          ),
        ],
      ),
    );
  }
}

/// Animated dot indicator showing which of the 3 pages is active.
class _PageIndicator extends StatelessWidget {
  final int currentPage;
  final int total;

  const _PageIndicator({required this.currentPage, required this.total});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (i) {
        final isActive = i == currentPage;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: isActive ? 18 : 5,
          height: 5,
          decoration: BoxDecoration(
            color: isActive
                ? const Color(0xFFDFFF00)
                : Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(3),
          ),
        );
      }),
    );
  }
}
