import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/responsive_layout.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final isTablet = ResponsiveLayout.isTablet(context);
    final horizontalPadding = isDesktop ? size.width * 0.08 : 24.0;

    final List<_SkillCategoryData> categories = [
      _SkillCategoryData(
        title: 'Languages',
        icon: Icons.code,
        skills: ['Dart', 'Kotlin', 'Java', 'C#', 'TypeScript', 'JavaScript'],
      ),
      _SkillCategoryData(
        title: 'Frameworks',
        icon: Icons.widgets,
        skills: ['Flutter', 'React', 'Next.js', 'React Native', 'ASP.NET Core'],
      ),
      _SkillCategoryData(
        title: 'State Management',
        icon: Icons.alt_route,
        skills: ['Bloc', 'Provider', 'Riverpod', 'GetX', 'Redux Toolkit', 'Context API'],
      ),
      _SkillCategoryData(
        title: 'Backend & APIs',
        icon: Icons.dns,
        skills: ['RESTful APIs', 'ASP.NET Core Web APIs', 'Node.js (basic)', 'Firebase Services'],
      ),
      _SkillCategoryData(
        title: 'Architecture & Practices',
        icon: Icons.layers,
        skills: ['Clean Architecture', 'MVVM', 'MVC', 'Modular & Feature-based Design'],
      ),
      _SkillCategoryData(
        title: 'Databases & Cloud',
        icon: Icons.storage,
        skills: ['Firestore', 'Realtime Database', 'EF Core', 'SQL Basics'],
      ),
      _SkillCategoryData(
        title: 'DevOps & App Stores',
        icon: Icons.cloud_done,
        skills: ['Git', 'CI/CD Pipelines', 'App Store Connect', 'Google Play Console'],
      ),
    ];

    int crossAxisCount = 1;
    if (isDesktop) {
      crossAxisCount = 3;
    } else if (isTablet) {
      crossAxisCount = 2;
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Row(
            children: [
              Text(
                '02. ',
                style: TextStyle(
                  color: AppTheme.getSecondary(context),
                  fontFamily: 'monospace',
                  fontSize: isDesktop ? 20 : 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Technical Skills',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontSize: isDesktop ? 32 : 26,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.getTextPrimary(context),
                    ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Divider(
                  color: AppTheme.getCardBorder(context).withValues(alpha:  0.3),
                  thickness: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'A comprehensive list of programming languages, frameworks, architecture paradigms, and databases I work with.',
            style: TextStyle(
              color: AppTheme.getTextSecondary(context), 
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 48),
          
          // Grid layout
          LayoutBuilder(
            builder: (context, constraints) {
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: categories.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 24,
                  mainAxisSpacing: 24,
                  childAspectRatio: isDesktop ? 1.35 : (isTablet ? 1.4 : 1.55),
                ),
                itemBuilder: (context, index) {
                  final cat = categories[index];
                  return _SkillCategoryCard(data: cat);
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SkillCategoryData {
  final String title;
  final IconData icon;
  final List<String> skills;

  _SkillCategoryData({
    required this.title,
    required this.icon,
    required this.skills,
  });
}

class _SkillCategoryCard extends StatefulWidget {
  final _SkillCategoryData data;

  const _SkillCategoryCard({required this.data});

  @override
  State<_SkillCategoryCard> createState() => _SkillCategoryCardState();
}

class _SkillCategoryCardState extends State<_SkillCategoryCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: _isHovered 
              ? AppTheme.getCardBg(context)
              : AppTheme.getCardBg(context).withValues(alpha:  0.4),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isHovered
                ? AppTheme.getPrimary(context).withValues(alpha:  0.6)
                : AppTheme.getCardBorder(context).withValues(alpha:  0.4),
            width: 1.0,
          ),
          boxShadow: _isHovered 
              ? AppTheme.getGlowShadow(context) 
              : AppTheme.getCardShadow(context),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title + Icon
            Row(
              children: [
                Icon(
                  widget.data.icon,
                  color: _isHovered ? AppTheme.getSecondary(context) : AppTheme.getPrimary(context),
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.data.title,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.getTextPrimary(context),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            // Skill Chips Wrap
            Expanded(
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: widget.data.skills
                      .map((skill) => _SkillChip(name: skill))
                      .toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SkillChip extends StatefulWidget {
  final String name;

  const _SkillChip({required this.name});

  @override
  State<_SkillChip> createState() => _SkillChipState();
}

class _SkillChipState extends State<_SkillChip> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: _isHovered
              ? AppTheme.getSecondary(context).withValues(alpha:  0.15)
              : (isDark ? Colors.white.withValues(alpha:  0.04) : Colors.black.withValues(alpha:  0.03)),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _isHovered
                ? AppTheme.getSecondary(context)
                : AppTheme.getCardBorder(context).withValues(alpha:  0.5),
            width: 1,
          ),
        ),
        child: Text(
          widget.name,
          style: TextStyle(
            color: _isHovered ? AppTheme.getSecondary(context) : AppTheme.getTextSecondary(context),
            fontSize: 13,
            fontWeight: _isHovered ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
