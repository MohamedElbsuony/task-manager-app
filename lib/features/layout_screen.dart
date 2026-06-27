import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/routing/route_paths.dart';
import 'package:task_manager/core/theme/app_typography.dart';
import 'package:task_manager/core/localization/extention.dart';
import 'package:task_manager/core/theme/extensions/app_theme_extension.dart';
import 'package:task_manager/core/theme/palette/app_palette.dart';

class LayoutScreen extends StatelessWidget {
  final Widget child;

  const LayoutScreen({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final int currentIndex = _getCurrentIndex(context);
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    // Dark Mode Navigation Bar uses dark grey, Light Mode uses pure white
    final Color backgroundColor = isDarkMode 
        ? Colors.grey[850]! 
        : AppPalette.white;

    return Scaffold(
      backgroundColor: isDarkMode ? Colors.grey[900] : AppPalette.scaffoldBackground,
      body: child,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          border: Border(
            top: BorderSide(
              color: isDarkMode ? Colors.grey[800]! : Colors.grey[200]!,
              width: 1.w,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(isDarkMode ? 30 : 6),
              blurRadius: 10,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Container(
            height: 60.h,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(
                  context: context,
                  index: 0,
                  currentIndex: currentIndex,
                  icon: Icons.home_rounded,
                  activeIcon: Icons.home_filled,
                  label: context.l10n.home,
                  isDarkMode: isDarkMode,
                ),
                _buildNavItem(
                  context: context,
                  index: 1,
                  currentIndex: currentIndex,
                  icon: Icons.person_outline_rounded,
                  activeIcon: Icons.person_rounded,
                  label: context.l10n.profile,
                  isDarkMode: isDarkMode,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Builds the navigation item for the bottom navigation bar.
  Widget _buildNavItem({
    required BuildContext context,
    required int index,
    required int currentIndex,
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required bool isDarkMode,
  }) {
    final bool isSelected = currentIndex == index;

    // Premium dynamic colors matching Light and Dark modes
    final Color activeColor = context.colors.bgPrimary.normal.defaultColor;

    final Color inactiveColor = isDarkMode
        ? Colors.grey[500]!
        : Colors.grey[600]!;

    final Color selectedBgColor = context.colors.bgPrimary.normal.defaultColor.withAlpha(isDarkMode ? 40 : 20);

    return GestureDetector(
      onTap: () => _onItemTapped(index, context),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? selectedBgColor : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? activeIcon : icon,
              color: isSelected ? activeColor : inactiveColor,
              size: 26,
            ),
            AnimatedCrossFade(
              firstChild: Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: Text(
                  label,
                  style: context.textStyles.textBaseBold.copyWith(
                    color: isSelected ? activeColor : inactiveColor,
                  ),
                ),
              ),
              secondChild: const SizedBox.shrink(),
              crossFadeState: isSelected
                  ? CrossFadeState.showFirst
                  : CrossFadeState.showSecond,
              duration: const Duration(milliseconds: 200),
            ),
          ],
        ),
      ),
    );
  }

  int _getCurrentIndex(BuildContext context) {
    final String location = GoRouterState.of(context).uri.toString();
    if (location.startsWith(RoutePaths.profile)) {
      return 1;
    }
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go(RoutePaths.home);
        break;
      case 1:
        context.go(RoutePaths.profile);
        break;
    }
  }
}
