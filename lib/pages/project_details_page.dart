// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../main.dart';
import '../models/project_model.dart';
import '../theme.dart';
import '../widgets/responsive_layout.dart';

class ProjectDetailsPage extends StatefulWidget {
  final Project project;

  const ProjectDetailsPage({
    super.key,
    required this.project,
  });

  @override
  State<ProjectDetailsPage> createState() => _ProjectDetailsPageState();
}

class _ProjectDetailsPageState extends State<ProjectDetailsPage> {
  String? _selectedImage;

  @override
  void initState() {
    super.initState();
    // Default to the first screenshot if available, otherwise thumbnail, otherwise null
    if (widget.project.screenshots != null && widget.project.screenshots!.isNotEmpty) {
      _selectedImage = widget.project.screenshots!.first;
    } else {
      _selectedImage = widget.project.imagePath;
    }
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final horizontalPadding = isDesktop ? size.width * 0.08 : 24.0;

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
            widget.project.title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 22,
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
          child: isDesktop ? _buildDesktopLayout(context) : _buildMobileLayout(context),
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Column: Screenshots Gallery + Project Details
        Expanded(
          flex: 5,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildGallerySection(context),
              const SizedBox(height: 32),
              _buildMainDetails(context),
            ],
          ),
        ),
        const SizedBox(width: 40),
        // Right Column: Stack & Links Sidebar
        Expanded(
          flex: 3,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSidebarCard(context),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildGallerySection(context),
        const SizedBox(height: 32),
        _buildSidebarCard(context),
        const SizedBox(height: 32),
        _buildMainDetails(context),
      ],
    );
  }

  // Visual Showcase Gallery
  Widget _buildGallerySection(BuildContext context) {
    final project = widget.project;
    final hasImages = _selectedImage != null;
    final allImages = <String>[];
    if (project.imagePath != null) allImages.add(project.imagePath!);
    if (project.screenshots != null) {
      for (var s in project.screenshots!) {
        if (!allImages.contains(s)) allImages.add(s);
      }
    }

    return Container(
      decoration: BoxDecoration(
        color: AppTheme.getCardBg(context),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.getCardBorder(context)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Main Preview
          AspectRatio(
            aspectRatio: 16 / 9,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: hasImages
                  ? Image.asset(
                      _selectedImage!,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => _buildPlaceholderGradient(context),
                    )
                  : _buildPlaceholderGradient(context),
            ),
          ),
          // Clickable Thumbnails (if multiple images are present)
          if (allImages.length > 1) ...[
            const SizedBox(height: 16),
            SizedBox(
              height: 70,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: allImages.length,
                itemBuilder: (context, index) {
                  final imgPath = allImages[index];
                  final isSelected = imgPath == _selectedImage;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedImage = imgPath),
                    child: Container(
                      width: 100,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSelected ? AppTheme.getSecondary(context) : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.asset(
                          imgPath,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => _buildPlaceholderGradient(context),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildPlaceholderGradient(BuildContext context) {
    return Container(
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
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.image_not_supported_outlined,
              size: 50,
              color: AppTheme.getPrimary(context).withOpacity(0.5),
            ),
            const SizedBox(height: 8),
            Text(
              'Interactive Showcase Fallback',
              style: TextStyle(
                fontSize: 14,
                color: AppTheme.getTextMuted(context),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Core Project details: Description & Features list
  Widget _buildMainDetails(BuildContext context) {
    final project = widget.project;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Description Card
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppTheme.getCardBg(context),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.getCardBorder(context)),
          ),
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Overview',
                style: TextStyle(
                  color: AppTheme.getTextPrimary(context),
                  fontWeight: FontWeight.w800,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                project.description,
                style: TextStyle(
                  color: AppTheme.getTextSecondary(context),
                  fontSize: 16,
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 32),
        // Key Achievements/Features
        Text(
          'Key Achievements & Features',
          style: TextStyle(
            color: AppTheme.getTextPrimary(context),
            fontWeight: FontWeight.w800,
            fontSize: 20,
          ),
        ),
        const SizedBox(height: 16),
        ...project.features.map((feat) => Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 4, right: 12),
                    height: 16,
                    width: 16,
                    decoration: const BoxDecoration(
                      color: AppTheme.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check,
                      size: 11,
                      color: Colors.white,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      feat,
                      style: TextStyle(
                        color: AppTheme.getTextSecondary(context),
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  // Right sidebar details card: Links & tech stack tags
  Widget _buildSidebarCard(BuildContext context) {
    final project = widget.project;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.getCardBg(context),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.getCardBorder(context)),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Classification',
            style: TextStyle(
              color: AppTheme.getTextMuted(context),
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(
                  project.category,
                  style: TextStyle(
                    color: AppTheme.getTextPrimary(context),
                    fontWeight: FontWeight.w800,
                    fontSize: 22,
                  ),
                ),
              ),
              if (project.isWorkInProgress) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.amber.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.amber.withOpacity(0.3)),
                  ),
                  child: const Text(
                    'IN PROGRESS',
                    style: TextStyle(
                      color: Colors.amber,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 24),
          
          // Action buttons
          Text(
            'PROJECT LINKS',
            style: TextStyle(
              color: AppTheme.getTextMuted(context),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 12),
          
          if (project.projectUrl != null) ...[
            _buildLinkButton(
              context: context,
              icon: Icons.launch,
              label: 'Visit Live Site',
              color: AppTheme.getSecondary(context),
              onTap: () => _launchUrl(project.projectUrl!),
            ),
            const SizedBox(height: 12),
          ],
          
          if (project.githubUrl != null) ...[
            _buildLinkButton(
              context: context,
              icon: Icons.code,
              label: 'View Repository',
              color: AppTheme.getPrimary(context),
              onTap: () => _launchUrl(project.githubUrl!),
            ),
            const SizedBox(height: 12),
          ],

          if (project.androidUrl != null) ...[
            _buildLinkButton(
              context: context,
              icon: Icons.phone_android,
              label: 'Get on Google Play',
              color: const Color(0xFF3DDC84), // Play Store Green
              onTap: () => _launchUrl(project.androidUrl!),
            ),
            const SizedBox(height: 12),
          ],

          if (project.iosUrl != null) ...[
            _buildLinkButton(
              context: context,
              icon: Icons.phone_iphone,
              label: 'Download on App Store',
              color: Colors.black87, // Apple Black
              onTap: () => _launchUrl(project.iosUrl!),
            ),
            const SizedBox(height: 12),
          ],

          if (project.projectUrl == null &&
              project.githubUrl == null &&
              project.androidUrl == null &&
              project.iosUrl == null) ...[
            Text(
              'No public links available for this project.',
              style: TextStyle(
                color: AppTheme.getTextMuted(context),
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 24),
          ],

        ],
      ),
    );
  }

  Widget _buildLinkButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withOpacity(0.4)),
            color: color.withOpacity(0.05),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 10),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
