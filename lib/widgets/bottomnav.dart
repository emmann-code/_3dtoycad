import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final void Function(int page) onNavigate;
  final VoidCallback onAddTap;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onNavigate,
    required this.onAddTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bg.withOpacity(0.97),
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 30),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _NavIcon(
                icon: Icons.grid_view_rounded,
                active: currentIndex == 0,
                onTap: () => onNavigate(0),
              ),
              _NavIcon(
                icon: Icons.layers_outlined,
                active: currentIndex == 1,
                onTap: () => onNavigate(1),
              ),
              // Center add button
              GestureDetector(
                onTap: onAddTap,
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.white.withOpacity(0.2),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  child: const Icon(Icons.add, color: Colors.black, size: 22),
                ),
              ),
              _NavIcon(
                icon: Icons.chat_bubble_outline,
                active: false,
                onTap: () {},
              ),
              _NavIcon(
                icon: Icons.person_outline,
                active: currentIndex == 2,
                onTap: () => onNavigate(2),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavIcon extends StatelessWidget {
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  const _NavIcon({
    required this.icon,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: active ? 1.0 : 0.35,
        child: Icon(icon, color: Colors.white, size: 24),
      ),
    );
  }
}
