import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme.dart';
import '../widgets/responsive_layout.dart';

class ExperienceSection extends StatefulWidget {
  const ExperienceSection({super.key});

  @override
  State<ExperienceSection> createState() => _ExperienceSectionState();
}

class _ExperienceSectionState extends State<ExperienceSection> {
  int _selectedIndex = 0;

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

  late final List<_ExperienceData> _jobs = [
    _ExperienceData(
      company: 'Technocrat IT',
      url: 'https://technocratgroup.co.uk/',
      location: 'Lagos State (Hybrid)',
      role: 'Software Engineer',
      period: 'Mar 2025 – Present',
      bullets: [
        'Spearheaded development of the CratCash application, leading API integrations and complex feature delivery.',
        'Design and implemented secure APIs for client consumption using ASP.NET Core Web APIs (C#).',
        'Implemented advanced face verification features by embedding Google ML Kit and TFLite neural network models.',
        'Integrated state-of-the-art Tap-to-Pay (NFC) capabilities and essential accessibility features (Text-to-Speech).',
        'Mentored, guided, and led a team of junior and mid-level engineers to follow clean architecture and code patterns.',
      ],
    ),
    _ExperienceData(
      company: 'Wiseki Technologies',
      url: 'https://wiseki.com/',
      location: 'Oyo State (On-site)',
      role: 'Software Engineer',
      period: 'Sep 2023 – Mar 2025',
      bullets: [
        'Successfully completed, optimized, and shipped the ShopNig e-commerce application.',
        'Integrated complex new features for SekiApp (crypto exchange) and Plug.ng (utility platform).',
        'Integrated Flutterwave payment gate, MetaMap KYC verification, OneSignal push notifications, and Intercom chat.',
        'Handled rigorous API integrations, debugged resource leaks, and drove mobile application performance improvements.',
      ],
    ),
    _ExperienceData(
      company: 'Freelance Engineer',
      url: null,
      location: 'Remote',
      role: 'Software Engineer',
      period: 'Jun 2020 – Sep 2023',
      bullets: [
        'Developed and deployed Abart Foods (E-commerce delivery) and Urge (Video Streaming service) mobile applications.',
        'Set up automated CI/CD pipelines (GitHub Actions) and managed App Store and Play Store releases.',
        'Integrated custom RESTful APIs, Firebase Authentication, Cloud Firestore, and real-time database updates.',
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final horizontalPadding = isDesktop ? size.width * 0.08 : 24.0;

    return Container(
      width: double.infinity,
      color: AppTheme.getSurface(context).withValues(alpha:  0.4),
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Title
          Row(
            children: [
              Text(
                '03. ',
                style: TextStyle(
                  color: AppTheme.getSecondary(context),
                  fontFamily: 'monospace',
                  fontSize: isDesktop ? 20 : 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Where I've Worked",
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
          const SizedBox(height: 48),
          
          // Layout
          ResponsiveLayout(
            mobileBody: _buildMobileLayout(),
            desktopBody: _buildDesktopLayout(),
            tabletBody: _buildDesktopLayout(),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Tab Headers Vertical
        SizedBox(
          width: 200,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(
              _jobs.length,
              (index) => _buildVerticalTabHeader(index),
            ),
          ),
        ),
        const SizedBox(width: 48),
        // Content Details Card
        Expanded(
          child: _buildJobDetailsCard(_jobs[_selectedIndex]),
        ),
      ],
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Tab Headers Horizontal scrolling
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(
              _jobs.length,
              (index) => _buildHorizontalTabHeader(index),
            ),
          ),
        ),
        const SizedBox(height: 32),
        // Content Details Card
        _buildJobDetailsCard(_jobs[_selectedIndex]),
      ],
    );
  }

  Widget _buildVerticalTabHeader(int index) {
    final isSelected = _selectedIndex == index;
    final cardBorderColor = AppTheme.getCardBorder(context).withValues(alpha:  0.3);

    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(
              color: isSelected ? AppTheme.getSecondary(context) : cardBorderColor,
              width: 2.0,
            ),
          ),
          color: isSelected ? AppTheme.getCardBg(context).withValues(alpha:  0.3) : Colors.transparent,
        ),
        child: Text(
          _jobs[index].company,
          style: TextStyle(
            color: isSelected ? AppTheme.getSecondary(context) : AppTheme.getTextMuted(context),
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            fontSize: 15,
          ),
        ),
      ),
    );
  }

  Widget _buildHorizontalTabHeader(int index) {
    final isSelected = _selectedIndex == index;
    final cardBorderColor = AppTheme.getCardBorder(context).withValues(alpha:  0.3);

    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? AppTheme.getSecondary(context) : cardBorderColor,
              width: 2.0,
            ),
          ),
          color: isSelected ? AppTheme.getCardBg(context).withValues(alpha:  0.3) : Colors.transparent,
        ),
        child: Text(
          _jobs[index].company,
          style: TextStyle(
            color: isSelected ? AppTheme.getSecondary(context) : AppTheme.getTextMuted(context),
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildJobDetailsCard(_ExperienceData job) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppTheme.getCardBg(context).withValues(alpha:  0.4),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.getCardBorder(context).withValues(alpha:  0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Role & Company Wrap
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                job.role,
                style: TextStyle(
                  fontSize: 20, 
                  color: AppTheme.getTextPrimary(context), 
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                ' @ ',
                style: TextStyle(
                  fontSize: 20, 
                  color: AppTheme.getSecondary(context), 
                  fontWeight: FontWeight.bold,
                ),
              ),
              _CompanyLink(
                name: job.company,
                url: job.url,
                onTap: job.url != null ? () => _launchUrl(job.url!) : null,
              ),
            ],
          ),
          const SizedBox(height: 8),
          
          // Period & Location
          Row(
            children: [
              Icon(Icons.calendar_today, size: 14, color: AppTheme.getTextMuted(context)),
              const SizedBox(width: 8),
              Text(
                job.period,
                style: TextStyle(color: AppTheme.getTextMuted(context), fontSize: 14),
              ),
              const SizedBox(width: 16),
              Icon(Icons.location_on_outlined, size: 14, color: AppTheme.getTextMuted(context)),
              const SizedBox(width: 4),
              Text(
                job.location,
                style: TextStyle(color: AppTheme.getTextMuted(context), fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          // Bullet points
          ...job.bullets.map((bullet) => Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Icon(
                        Icons.play_arrow_outlined,
                        color: AppTheme.getSecondary(context),
                        size: 14,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        bullet,
                        style: TextStyle(
                          color: AppTheme.getTextSecondary(context),
                          fontSize: 15,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}

class _CompanyLink extends StatefulWidget {
  final String name;
  final String? url;
  final VoidCallback? onTap;

  const _CompanyLink({
    required this.name,
    this.url,
    this.onTap,
  });

  @override
  State<_CompanyLink> createState() => _CompanyLinkState();
}

class _CompanyLinkState extends State<_CompanyLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final hasUrl = widget.url != null;
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: hasUrl ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: widget.onTap,
        child: Text(
          widget.name,
          style: TextStyle(
            fontSize: 20,
            color: _isHovered && hasUrl ? AppTheme.getSecondary(context) : AppTheme.getPrimary(context),
            fontWeight: FontWeight.bold,
            decoration: _isHovered && hasUrl ? TextDecoration.underline : TextDecoration.none,
          ),
        ),
      ),
    );
  }
}

class _ExperienceData {
  final String company;
  final String? url;
  final String location;
  final String role;
  final String period;
  final List<String> bullets;

  _ExperienceData({
    required this.company,
    required this.url,
    required this.location,
    required this.role,
    required this.period,
    required this.bullets,
  });
}
