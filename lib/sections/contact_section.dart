import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme.dart';
import '../widgets/responsive_layout.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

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
    final size = MediaQuery.of(context).size;
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final horizontalPadding = isDesktop ? size.width * 0.08 : 24.0;
    final primaryTextColor = AppTheme.getTextPrimary(context);
    final mutedTextColor = AppTheme.getTextMuted(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 100),
      color: AppTheme.getSurface(context).withValues(alpha:  0.4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Section Title
          Text(
            '05. What\'s Next?',
            style: TextStyle(
              color: AppTheme.getSecondary(context),
              fontFamily: 'monospace',
              fontSize: isDesktop ? 18 : 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Get In Touch',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontSize: isDesktop ? 48 : 32,
                  fontWeight: FontWeight.bold,
                  color: primaryTextColor,
                ),
          ),
          const SizedBox(height: 24),
          
          // Paragraph description
          const SizedBox(
            width: 600,
            child: Text(
              'My inbox is always open. Whether you have a project in mind, a job opportunity, or just want to discuss software engineering, FinTech, or clean architecture, feel free to reach out!',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppTheme.textSecondaryDark, // Keep it high contrast slate gray for text readability
                fontSize: 16,
                height: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 48),

          // Action Button
          _ContactButton(
            text: 'Say Hello',
            onPressed: () => _launchUrl('mailto:frankuzoma001@gmail.com'),
          ),
          const SizedBox(height: 40),

          // Inline phone numbers for convenience
          Wrap(
            spacing: 24,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              _TextLink(
                icon: Icons.phone,
                text: '+234 908 334 1993',
                onTap: () => _launchUrl('tel:+2349083341993'),
              ),
              _TextLink(
                icon: Icons.phone_android,
                text: '+234 803 870 7212',
                onTap: () => _launchUrl('tel:+2348038707212'),
              ),
            ],
          ),
          const SizedBox(height: 80),

          Divider(color: AppTheme.getCardBorder(context).withValues(alpha:  0.3)),
          const SizedBox(height: 32),

          // Footer Text
          Text(
            'Designed & Built by Ikem F. Uzoma',
            style: TextStyle(
              color: mutedTextColor,
              fontSize: 13,
              fontFamily: 'monospace',
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '© 2026',
            style: TextStyle(
              color: mutedTextColor.withValues(alpha:  0.5),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;

  const _ContactButton({
    required this.text,
    required this.onPressed,
  });

  @override
  State<_ContactButton> createState() => _ContactButtonState();
}

class _ContactButtonState extends State<_ContactButton> {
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
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(30),
              boxShadow: _isHovered ? AppTheme.getPremiumShadow(context) : null,
            ),
            child: Text(
              widget.text,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TextLink extends StatefulWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;

  const _TextLink({
    required this.icon,
    required this.text,
    required this.onTap,
  });

  @override
  State<_TextLink> createState() => _TextLinkState();
}

class _TextLinkState extends State<_TextLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              widget.icon,
              size: 16,
              color: _isHovered ? AppTheme.getSecondary(context) : AppTheme.getTextMuted(context),
            ),
            const SizedBox(width: 8),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 150),
              style: TextStyle(
                color: _isHovered ? AppTheme.getSecondary(context) : AppTheme.getTextSecondary(context),
                fontSize: 14,
                fontWeight: _isHovered ? FontWeight.bold : FontWeight.w500,
              ),
              child: Text(widget.text),
            ),
          ],
        ),
      ),
    );
  }
}
