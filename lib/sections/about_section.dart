import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme.dart';
import '../widgets/responsive_layout.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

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

  void _copyToClipboard(BuildContext context, String text, String label) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label copied to clipboard!'),
        backgroundColor: AppTheme.getSecondary(context),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final horizontalPadding = isDesktop ? size.width * 0.08 : 24.0;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 80),
      color: AppTheme.getSurface(context).withValues(alpha: .4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Row(
            children: [
              Text(
                '01. ',
                style: TextStyle(
                  color: AppTheme.getSecondary(context),
                  fontFamily: 'monospace',
                  fontSize: isDesktop ? 20 : 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'About Me',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontSize: isDesktop ? 32 : 26,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.getTextPrimary(context),
                    ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Divider(
                  color: AppTheme.getCardBorder(context).withValues(alpha: .3),
                  thickness: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          
          ResponsiveLayout(
            mobileBody: _buildMobileLayout(context),
            desktopBody: _buildDesktopLayout(context),
            tabletBody: _buildDesktopLayout(context),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Biography
        Expanded(
          flex: 6,
          child: _buildBio(context),
        ),
        const SizedBox(width: 60),
        // Contact Cards Grid & Education
        Expanded(
          flex: 5,
          child: _buildQuickInfo(context),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildBio(context),
        const SizedBox(height: 48),
        _buildQuickInfo(context),
      ],
    );
  }

  Widget _buildBio(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final secondaryTextColor = AppTheme.getTextSecondary(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'A passion for crafting scalable solutions',
          style: textTheme.titleLarge?.copyWith(
            color: AppTheme.getPrimary(context),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'I am a Software Engineer dedicated to writing clean, maintainable, and efficient code. I specialize in building cross-platform applications with Flutter, robust APIs with C#/.NET Core, and modern web interfaces using React/Next.js.',
          style: textTheme.bodyLarge?.copyWith(color: secondaryTextColor),
        ),
        const SizedBox(height: 16),
        Text(
          'Throughout my career in FinTech, e-commerce, and media sectors, I have specialized in bridging the gap between mobile user experiences and backend performance. Whether implementing NFC Tap-to-Pay, embedding AI face recognition models, or designing clean MVC/BLoC state machines, my goal is always to deliver clean architecture that scales.',
          style: textTheme.bodyLarge?.copyWith(color: secondaryTextColor),
        ),
        const SizedBox(height: 16),
        Text(
          "I hold a Bachelor's Degree in Building Technology from Enugu State University, which instilled in me strong analytical principles, project management methodologies, and structural planning, which I apply daily to digital systems.",
          style: textTheme.bodyLarge?.copyWith(color: secondaryTextColor),
        ),
      ],
    );
  }

  Widget _buildQuickInfo(BuildContext context) {
    final primaryTextColor = AppTheme.getTextPrimary(context);
    final secondaryTextColor = AppTheme.getTextSecondary(context);
    final mutedTextColor = AppTheme.getTextMuted(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Information',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: primaryTextColor,
              ),
        ),
        const SizedBox(height: 20),
        
        // Info items
        _InfoTile(
          icon: Icons.location_on,
          label: 'Location',
          value: 'Ibadan, Oyo State, Nigeria',
          onTap: () {},
        ),
        const SizedBox(height: 12),
        _InfoTile(
          icon: Icons.email,
          label: 'Email Address',
          value: 'frankuzoma001@gmail.com',
          onTap: () => _launchUrl('mailto:frankuzoma001@gmail.com'),
          onLongPress: () => _copyToClipboard(context, 'frankuzoma001@gmail.com', 'Email'),
          tooltip: 'Click to Email | Hold to Copy',
        ),
        const SizedBox(height: 12),
        _InfoTile(
          icon: Icons.phone,
          label: 'Primary Phone',
          value: '+234 908 334 1993',
          onTap: () => _launchUrl('tel:+2349083341993'),
          onLongPress: () => _copyToClipboard(context, '+2349083341993', 'Phone'),
          tooltip: 'Click to Call | Hold to Copy',
        ),
        const SizedBox(height: 12),
        _InfoTile(
          icon: Icons.phone_android,
          label: 'Secondary Phone',
          value: '+234 803 870 7212',
          onTap: () => _launchUrl('tel:+2348038707212'),
          onLongPress: () => _copyToClipboard(context, '+2348038707212', 'Secondary Phone'),
          tooltip: 'Click to Call | Hold to Copy',
        ),
        
        const SizedBox(height: 32),
        Text(
          'Education',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: primaryTextColor,
              ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppTheme.getCardBg(context).withValues(alpha: .5),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppTheme.getCardBorder(context).withValues(alpha: .5)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.school, color: AppTheme.getPrimary(context), size: 28),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'B.Tech Building Technology',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: primaryTextColor,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Enugu State University',
                      style: TextStyle(color: secondaryTextColor, fontSize: 14),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Graduated: 2009 – 2014',
                      style: TextStyle(color: mutedTextColor, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoTile extends StatefulWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;
  final String? tooltip;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    this.onLongPress,
    this.tooltip,
  });

  @override
  State<_InfoTile> createState() => _InfoTileState();
}

class _InfoTileState extends State<_InfoTile> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final hasAction = widget.tooltip != null;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: hasAction ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: widget.onTap,
        onLongPress: widget.onLongPress,
        child: Tooltip(
          message: widget.tooltip ?? '',
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: _isHovered && hasAction
                  ? AppTheme.getCardBg(context)
                  : AppTheme.getCardBg(context).withValues(alpha: .3),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _isHovered && hasAction
                    ? AppTheme.getSecondary(context).withValues(alpha: .4)
                    : AppTheme.getCardBorder(context).withValues(alpha: .3),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  widget.icon,
                  color: _isHovered && hasAction ? AppTheme.getSecondary(context) : AppTheme.getPrimary(context),
                  size: 24,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.label,
                        style: TextStyle(
                          color: AppTheme.getTextMuted(context),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.value,
                        style: TextStyle(
                          color: AppTheme.getTextPrimary(context),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                if (hasAction)
                  Icon(
                    Icons.arrow_forward_ios,
                    color: _isHovered 
                        ? AppTheme.getSecondary(context) 
                        : (isDark ? Colors.white24 : Colors.black12),
                    size: 14,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
