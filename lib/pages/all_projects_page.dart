// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import '../main.dart';
import '../models/project_model.dart';
import '../theme.dart';
import '../widgets/project_card.dart';
import '../widgets/responsive_layout.dart';
import '../data/projects_data.dart';

class AllProjectsPage extends StatefulWidget {
  const AllProjectsPage({super.key});

  @override
  State<AllProjectsPage> createState() => _AllProjectsPageState();
}

class _AllProjectsPageState extends State<AllProjectsPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<Project> _allProjects = ProjectsData.projects;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final isTablet = ResponsiveLayout.isTablet(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final horizontalPadding = isDesktop ? size.width * 0.08 : 24.0;

    // Filter projects based on query
    final filteredProjects = _allProjects.where((p) {
      final query = _searchQuery.toLowerCase();
      final titleMatch = p.title.toLowerCase().contains(query);
      final descMatch = p.description.toLowerCase().contains(query);
      final tagMatch = p.tags.any((tag) => tag.toLowerCase().contains(query));
      return titleMatch || descMatch || tagMatch;
    }).toList();

    int crossAxisCount = 1;
    if (isDesktop) {
      crossAxisCount = 3;
    } else if (isTablet) {
      crossAxisCount = 2;
    }

    return Scaffold(
      backgroundColor: AppTheme.getBackground(context),
      appBar: AppBar(
        backgroundColor: AppTheme.getSurface(context),
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: AppTheme.getTextPrimary(context)),
          onPressed: () => Navigator.pop(context),
        ),
        title: ShaderMask(
          shaderCallback: (bounds) => AppTheme.primaryGradient.createShader(bounds),
          child: Text(
            'Project Explorer',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: isDesktop ? 22 : 18,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isDark ? Icons.light_mode : Icons.dark_mode,
              color: AppTheme.getTextPrimary(context),
            ),
            onPressed: () => MyApp.toggleTheme(context),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Intro
              Text(
                'Explore All Works',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontSize: isDesktop ? 36 : 28,
                      fontWeight: FontWeight.w800,
                      color: AppTheme.getTextPrimary(context),
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'A detailed directory of systems, mobile apps, and platforms I have architected, built, and shipped.',
                style: TextStyle(
                  color: AppTheme.getTextSecondary(context),
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 32),
              
              // Search Bar
              _buildSearchBar(context),
              const SizedBox(height: 40),
              
              // Grid list
              filteredProjects.isEmpty
                  ? _buildEmptyResults(context)
                  : GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filteredProjects.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 24,
                        mainAxisSpacing: 24,
                        childAspectRatio: isDesktop ? 1.05 : (isTablet ? 0.95 : 1.0),
                      ),
                      itemBuilder: (context, index) {
                        return ProjectCard(project: filteredProjects[index]);
                      },
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      decoration: BoxDecoration(
        color: AppTheme.getCardBg(context).withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.getCardBorder(context).withOpacity(0.5),
        ),
      ),
      child: TextField(
        controller: _searchController,
        style: TextStyle(color: AppTheme.getTextPrimary(context)),
        decoration: InputDecoration(
          icon: Icon(Icons.search, color: AppTheme.getSecondary(context)),
          hintText: 'Search by project name, tech stack, description...',
          hintStyle: TextStyle(color: AppTheme.getTextMuted(context)),
          border: InputBorder.none,
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, size: 18),
                  color: AppTheme.getTextSecondary(context),
                  onPressed: () {
                    setState(() {
                      _searchController.clear();
                      _searchQuery = '';
                    });
                  },
                )
              : null,
        ),
        onChanged: (val) {
          setState(() {
            _searchQuery = val;
          });
        },
      ),
    );
  }

  Widget _buildEmptyResults(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 80.0),
        child: Column(
          children: [
            Icon(
              Icons.search_off,
              size: 64,
              color: AppTheme.getTextMuted(context),
            ),
            const SizedBox(height: 16),
            Text(
              'No projects matched "$_searchQuery"',
              style: TextStyle(
                fontSize: 18,
                color: AppTheme.getTextPrimary(context),
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Try adjusting your search keywords or search tags.',
              style: TextStyle(
                color: AppTheme.getTextMuted(context),
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
