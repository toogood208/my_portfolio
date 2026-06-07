import 'package:flutter/material.dart';
import 'main.dart';
import 'theme.dart';
import 'widgets/navbar.dart';
import 'widgets/responsive_layout.dart';
import 'sections/hero_section.dart';
import 'sections/about_section.dart';
import 'sections/skills_section.dart';
import 'sections/experience_section.dart';
import 'sections/projects_section.dart';
import 'sections/contact_section.dart';

class PortfolioHome extends StatefulWidget {
  const PortfolioHome({super.key});

  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {
  final ScrollController _scrollController = ScrollController();
  final List<GlobalKey> _sectionKeys = List.generate(6, (_) => GlobalKey());
  int _activeSectionIndex = 0;
  bool _isScrollingAutomatically = false;

  final List<String> _navItems = [
    'Home',
    'About',
    'Skills',
    'Experience',
    'Projects',
    'Contact',
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScrollListener);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  void _onScrollListener() {
    if (_isScrollingAutomatically) return;

    int activeIndex = 0;
    double minDistance = double.infinity;

    for (int i = 0; i < _sectionKeys.length; i++) {
      final keyContext = _sectionKeys[i].currentContext;
      if (keyContext != null) {
        final box = keyContext.findRenderObject() as RenderBox?;
        if (box != null && box.attached) {
          final position = box.localToGlobal(Offset.zero);
          final distance = position.dy.abs();
          if (distance < minDistance) {
            minDistance = distance;
            activeIndex = i;
          }
        }
      }
    }

    if (activeIndex != _activeSectionIndex) {
      setState(() {
        _activeSectionIndex = activeIndex;
      });
    }
  }

  void _scrollToSection(int index) async {
    final keyContext = _sectionKeys[index].currentContext;
    if (keyContext != null) {
      setState(() {
        _isScrollingAutomatically = true;
        _activeSectionIndex = index;
      });

      await Scrollable.ensureVisible(
        keyContext,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
      );

      // Add a slight delay before enabling the scroll listener again
      await Future.delayed(const Duration(milliseconds: 100));
      setState(() {
        _isScrollingAutomatically = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = ResponsiveLayout.isMobile(context);

    return Scaffold(
      backgroundColor: AppTheme.getBackground(context),
      endDrawer: isMobile ? _buildEndDrawer() : null,
      body: Stack(
        children: [
          // 1. Ambient Background glow blobs
          const Positioned.fill(child: _BackgroundGlows()),

          // 2. Main content scroll view
          Positioned.fill(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  // Spacer to offset for floating navbar
                  const SizedBox(height: 100),
                  
                  // Sections
                  Container(key: _sectionKeys[0], child: HeroSection(
                    onViewProjectsTap: () => _scrollToSection(4), // Projects is index 4
                    onContactTap: () => _scrollToSection(5),       // Contact is index 5
                  )),
                  Container(key: _sectionKeys[1], child: const AboutSection()),
                  Container(key: _sectionKeys[2], child: const SkillsSection()),
                  Container(key: _sectionKeys[3], child: const ExperienceSection()),
                  Container(key: _sectionKeys[4], child: const ProjectsSection()),
                  Container(key: _sectionKeys[5], child: const ContactSection()),
                ],
              ),
            ),
          ),

          // 3. Floating Glass Navbar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: NavBar(
              navItems: _navItems,
              activeIndex: _activeSectionIndex,
              onNavItemTap: (index) {
                _scrollToSection(index);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEndDrawer() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Drawer(
      backgroundColor: AppTheme.getSurface(context),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Text(
                'Navigation',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppTheme.getPrimary(context),
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
            const Divider(color: Colors.white12),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  ...List.generate(
                    _navItems.length,
                    (index) {
                      final isSelected = _activeSectionIndex == index;
                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 4.0),
                        title: Text(
                          _navItems[index],
                          style: TextStyle(
                            fontSize: 16.0,
                            color: isSelected ? AppTheme.getSecondary(context) : AppTheme.getTextSecondary(context),
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                          ),
                        ),
                        trailing: isSelected ? Icon(Icons.arrow_forward_ios, color: AppTheme.getSecondary(context), size: 16) : null,
                        onTap: () {
                          Navigator.pop(context); // Close Drawer
                          _scrollToSection(index);
                        },
                      );
                    },
                  ),
                  const Divider(color: Colors.white12),
                  // Theme Toggler ListTile inside mobile drawer
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 4.0),
                    leading: Icon(
                      isDark ? Icons.light_mode : Icons.dark_mode,
                      color: AppTheme.getTextPrimary(context),
                    ),
                    title: Text(
                      isDark ? 'Light Mode' : 'Dark Mode',
                      style: TextStyle(
                        fontSize: 16.0,
                        color: AppTheme.getTextPrimary(context),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    onTap: () {
                      Navigator.pop(context); // Close Drawer
                      MyApp.toggleTheme(context);
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BackgroundGlows extends StatelessWidget {
  const _BackgroundGlows();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // We lower the opacity in light mode to ensure text readability remains perfect
    final primaryOpacity = isDark ? 0.12 : 0.04;
    final secondaryOpacity = isDark ? 0.08 : 0.03;
    final accentOpacity = isDark ? 0.06 : 0.02;

    return Stack(
      children: [
        // Top Left Blob
        Positioned(
          top: -100,
          left: -100,
          child: _GlowCircle(
            color: AppTheme.primary.withValues(alpha:  primaryOpacity),
            size: width * 0.45,
          ),
        ),
        // Middle Right Blob
        Positioned(
          top: 800,
          right: -200,
          child: _GlowCircle(
            color: AppTheme.secondary.withValues(alpha:  secondaryOpacity),
            size: width * 0.5,
          ),
        ),
        // Lower Left Blob
        Positioned(
          bottom: 200,
          left: -150,
          child: _GlowCircle(
            color: AppTheme.accent.withValues(alpha:  accentOpacity),
            size: width * 0.4,
          ),
        ),
      ],
    );
  }
}

class _GlowCircle extends StatelessWidget {
  final Color color;
  final double size;

  const _GlowCircle({
    required this.color,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    if (size <= 0) return const SizedBox.shrink();
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
      child: ClipOval(
        child: Container(
          decoration: const BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.transparent, // Shadow fallback
              ),
            ],
          ),
        ),
      ),
    );
  }
}
