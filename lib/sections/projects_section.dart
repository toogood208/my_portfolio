// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import '../models/project_model.dart';
import '../widgets/project_card.dart';
import '../widgets/responsive_layout.dart';
import '../pages/all_projects_page.dart';
import '../theme.dart';
import '../data/projects_data.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final isTablet = ResponsiveLayout.isTablet(context);
    final horizontalPadding = isDesktop ? size.width * 0.08 : 24.0;

    // Featured projects to display on the Home page (Top 6)
    final List<Project> featuredProjects = ProjectsData.projects.take(6).toList();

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
                '04. ',
                style: TextStyle(
                  color: AppTheme.getSecondary(context),
                  fontFamily: 'monospace',
                  fontSize: isDesktop ? 20 : 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Featured Projects',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontSize: isDesktop ? 32 : 26,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.getTextPrimary(context),
                    ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Divider(
                  color: AppTheme.getCardBorder(context).withOpacity(0.3),
                  thickness: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'A selection of commercial applications and systems I have helped build, scale, and deliver.',
            style: TextStyle(
              color: AppTheme.getTextSecondary(context), 
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 48),

          // Grid View of Featured Project Cards
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: featuredProjects.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 24,
              mainAxisSpacing: 24,
              childAspectRatio: isDesktop ? 1.05 : (isTablet ? 0.95 : 1.0),
            ),
            itemBuilder: (context, index) {
              return ProjectCard(project: featuredProjects[index]);
            },
          ),
          const SizedBox(height: 54),
          
          // View All Projects CTA Button
          Center(
            child: _ViewAllButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AllProjectsPage()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ViewAllButton extends StatefulWidget {
  final VoidCallback onPressed;

  const _ViewAllButton({required this.onPressed});

  @override
  State<_ViewAllButton> createState() => _ViewAllButtonState();
}

class _ViewAllButtonState extends State<_ViewAllButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.05 : 1.0,
        duration: const Duration(milliseconds: 150),
        child: InkWell(
          onTap: widget.onPressed,
          borderRadius: BorderRadius.circular(30),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
            decoration: BoxDecoration(
              color: _isHovered
                  ? AppTheme.getPrimary(context).withOpacity(0.1)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: _isHovered ? AppTheme.getSecondary(context) : AppTheme.getPrimary(context),
                width: 1.5,
              ),
              boxShadow: _isHovered ? AppTheme.getGlowShadow(context) : null,
            ),
            child: Text(
              'View All Projects',
              style: TextStyle(
                color: _isHovered ? AppTheme.getSecondary(context) : AppTheme.getPrimary(context),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
