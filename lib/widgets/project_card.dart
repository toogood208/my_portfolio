// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/project_model.dart';
import '../theme.dart';
import '../pages/project_details_page.dart';

class ProjectCard extends StatefulWidget {
  final Project project;

  const ProjectCard({
    super.key,
    required this.project,
  });

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _isHovered = false;

  Future<void> _launchUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url);
      }
    } catch (_) {
      // Fail silently
    }
  }

  @override
  Widget build(BuildContext context) {
    final proj = widget.project;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ProjectDetailsPage(project: proj),
            ),
          );
        },
        child: AnimatedScale(
          scale: _isHovered ? 1.02 : 1.0,
          duration: const Duration(milliseconds: 200),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: _isHovered ? AppTheme.getCardBg(context) : AppTheme.getCardBg(context).withOpacity(0.4),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: _isHovered
                  ? AppTheme.getPrimary(context).withOpacity(0.6)
                  : AppTheme.getCardBorder(context).withOpacity(0.4),
              width: 1.0,
            ),
            boxShadow: _isHovered ? AppTheme.getGlowShadow(context) : AppTheme.getCardShadow(context),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top section: Image screenshot or Folder Icon Placeholder
                _buildHeaderImage(context),
                
                // Content Section
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Project Title
                        Text(
                          proj.title,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.getTextPrimary(context),
                          ),
                        ),
                        const SizedBox(height: 2),
                        
                        // Category
                        Row(
                          children: [
                            Text(
                              proj.category,
                              style: TextStyle(
                                color: AppTheme.getSecondary(context),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                fontFamily: 'monospace',
                              ),
                            ),
                            if (proj.isWorkInProgress) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.amber.withOpacity(0.12),
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(color: Colors.amber.withOpacity(0.3)),
                                ),
                                child: const Text(
                                  'IN PROGRESS',
                                  style: TextStyle(
                                    color: Colors.amber,
                                    fontSize: 9,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 8),
                        
                        // Description
                        Text(
                          proj.description,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: AppTheme.getTextSecondary(context),
                            fontSize: 13.5,
                            height: 1.4,
                          ),
                        ),
                        const Spacer(),
                        
                        // Action links footer
                        _buildFooterLinks(context),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
    );
  }

  Widget _buildHeaderImage(BuildContext context) {
    final proj = widget.project;
    
    if (proj.imagePath != null) {
      return SizedBox(
        height: 140,
        width: double.infinity,
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
          child: AnimatedScale(
            scale: _isHovered ? 1.05 : 1.0,
            duration: const Duration(milliseconds: 200),
            child: Image.asset(
              proj.imagePath!,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                // Fallback to gradient if load fails
                return _buildFolderPlaceholder(context);
              },
            ),
          ),
        ),
      );
    }
    
    return _buildFolderPlaceholder(context);
  }

  Widget _buildFolderPlaceholder(BuildContext context) {
    return Container(
      height: 140,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.getPrimary(context).withOpacity(0.15),
            AppTheme.getSecondary(context).withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      alignment: Alignment.center,
      child: Icon(
        Icons.folder_open_outlined,
        color: _isHovered ? AppTheme.getSecondary(context) : AppTheme.getPrimary(context),
        size: 44,
      ),
    );
  }

  Widget _buildFooterLinks(BuildContext context) {
    final proj = widget.project;
    
    if (proj.githubUrl == null && proj.projectUrl == null) {
      return const SizedBox.shrink();
    }
    
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (proj.githubUrl != null)
          _LinkIconButton(
            icon: Icons.code,
            tooltip: 'View Source Code',
            onTap: () => _launchUrl(proj.githubUrl!),
          ),
        if (proj.githubUrl != null && proj.projectUrl != null)
          const SizedBox(width: 12),
        if (proj.projectUrl != null)
          _LinkIconButton(
            icon: Icons.launch,
            tooltip: 'Visit Live Site',
            onTap: () => _launchUrl(proj.projectUrl!),
          ),
      ],
    );
  }
}

class _LinkIconButton extends StatefulWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  const _LinkIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  @override
  State<_LinkIconButton> createState() => _LinkIconButtonState();
}

class _LinkIconButtonState extends State<_LinkIconButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Tooltip(
        message: widget.tooltip,
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: _isHovered
                  ? AppTheme.getSecondary(context).withOpacity(0.15)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: _isHovered
                    ? AppTheme.getSecondary(context).withOpacity(0.3)
                    : Colors.transparent,
              ),
            ),
            child: Icon(
              widget.icon,
              size: 18,
              color: _isHovered 
                  ? AppTheme.getSecondary(context) 
                  : (isDark ? Colors.white70 : Colors.black87),
            ),
          ),
        ),
      ),
    );
  }
}
