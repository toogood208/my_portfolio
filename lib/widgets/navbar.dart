import 'dart:ui';
import 'package:flutter/material.dart';
import '../main.dart';
import '../theme.dart';
import 'responsive_layout.dart';

class NavBar extends StatelessWidget implements PreferredSizeWidget {
  final List<String> navItems;
  final Function(int) onNavItemTap;
  final int activeIndex;

  const NavBar({
    super.key,
    required this.navItems,
    required this.onNavItemTap,
    required this.activeIndex,
  });

  @override
  Size get preferredSize => const Size.fromHeight(80.0);

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16.0),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 12.0, sigmaY: 12.0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
            decoration: BoxDecoration(
              color: AppTheme.getSurface(context).withValues(alpha:  isDark ? 0.7 : 0.8),
              borderRadius: BorderRadius.circular(16.0),
              border: Border.all(
                color: AppTheme.getCardBorder(context).withValues(alpha:  0.5),
                width: 1.0,
              ),
              boxShadow: AppTheme.getCardShadow(context),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Logo
                GestureDetector(
                  onTap: () => onNavItemTap(0),
                  child: ShaderMask(
                    shaderCallback: (bounds) => AppTheme.primaryGradient.createShader(bounds),
                    child: Text(
                      'Ikem F. U.',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.2,
                          ),
                    ),
                  ),
                ),
                
                // Navigation items & Theme switch
                if (isMobile)
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(
                          isDark ? Icons.light_mode : Icons.dark_mode,
                          color: AppTheme.getTextPrimary(context),
                        ),
                        onPressed: () => MyApp.toggleTheme(context),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        icon: Icon(Icons.menu, color: AppTheme.getTextPrimary(context)),
                        onPressed: () {
                          Scaffold.of(context).openEndDrawer();
                        },
                      ),
                    ],
                  )
                else
                  Row(
                    children: [
                      ...List.generate(
                        navItems.length,
                        (index) => _NavBarItem(
                          title: navItems[index],
                          isActive: activeIndex == index,
                          onTap: () => onNavItemTap(index),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Theme Switcher Button
                      IconButton(
                        icon: Icon(
                          isDark ? Icons.light_mode : Icons.dark_mode,
                          color: AppTheme.getTextPrimary(context),
                        ),
                        onPressed: () => MyApp.toggleTheme(context),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavBarItem extends StatefulWidget {
  final String title;
  final bool isActive;
  final VoidCallback onTap;

  const _NavBarItem({
    required this.title,
    required this.isActive,
    required this.onTap,
  });

  @override
  State<_NavBarItem> createState() => _NavBarItemState();
}

class _NavBarItemState extends State<_NavBarItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final activeColor = AppTheme.primary;
    final hoverColor = AppTheme.secondary;
    final defaultColor = AppTheme.getTextSecondary(context);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 16.0),
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: widget.isActive
                    ? activeColor
                    : _isHovered
                        ? hoverColor.withValues(alpha:  0.6)
                        : Colors.transparent,
                width: 2.0,
              ),
            ),
          ),
          child: Text(
            widget.title,
            style: TextStyle(
              fontSize: 15.0,
              fontWeight: widget.isActive ? FontWeight.w600 : FontWeight.w500,
              color: widget.isActive
                  ? activeColor
                  : _isHovered
                      ? hoverColor
                      : defaultColor,
            ),
          ),
        ),
      ),
    );
  }
}
