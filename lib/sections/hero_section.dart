import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/responsive_layout.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onViewProjectsTap;
  final VoidCallback onContactTap;

  const HeroSection({
    super.key,
    required this.onViewProjectsTap,
    required this.onContactTap,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDesktop = ResponsiveLayout.isDesktop(context);
    final horizontalPadding = isDesktop ? size.width * 0.08 : 24.0;

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(minHeight: size.height * 0.85),
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 40),
      alignment: Alignment.center,
      child: ResponsiveLayout(
        mobileBody: _buildMobileLayout(context),
        desktopBody: _buildDesktopLayout(context),
        tabletBody: _buildDesktopLayout(context), // Treat tablet as scaled desktop
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Text Info Left
        Expanded(
          flex: 6,
          child: _buildIntroText(context, false),
        ),
        const SizedBox(width: 48),
        // Profile Image Right
        const Expanded(
          flex: 5,
          child: Center(child: _ProfileImageWidget()),
        ),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildIntroText(context, true),
        const SizedBox(height: 40),
        const Center(child: _ProfileImageWidget()),
      ],
    );
  }

  Widget _buildIntroText(BuildContext context, bool isMobile) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ShaderMask(
          shaderCallback: (bounds) => AppTheme.primaryGradient.createShader(bounds),
          child: Text(
            'HELLO, WORLD!',
            style: textTheme.bodyLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              letterSpacing: 3.0,
              fontSize: isMobile ? 14 : 16,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          "I'm Ikem F. Uzoma",
          style: textTheme.displayLarge?.copyWith(
            fontSize: isMobile ? 36 : 64,
            fontWeight: FontWeight.w800,
            height: 1.1,
          ),
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
        ),
        const SizedBox(height: 16),
        // Subtitle / Main Role with gradient styling
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [AppTheme.primaryLight, AppTheme.secondary],
          ).createShader(bounds),
          child: Text(
            'Software Engineer (Mobile, Web & Backend)',
            style: textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: isMobile ? 18 : 24,
            ),
            textAlign: isMobile ? TextAlign.center : TextAlign.left,
          ),
        ),
        const SizedBox(height: 24),
        Text(
          'Highly motivated and results-oriented Software Engineer with experience building mobile, web, and backend solutions across FinTech, e-commerce, and media domains. Experienced with Flutter, C#/.NET, Android (Kotlin), React, Next.js, and React Native.',
          style: textTheme.bodyLarge?.copyWith(
            fontSize: isMobile ? 15 : 18,
            color: AppTheme.getTextSecondary(context),
          ),
          textAlign: isMobile ? TextAlign.center : TextAlign.left,
        ),
        const SizedBox(height: 32),
        // Action Buttons Row
        Wrap(
          spacing: 16,
          runSpacing: 16,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            _CTAButton(
              text: 'View My Work',
              onPressed: onViewProjectsTap,
              isPrimary: true,
            ),
            _CTAButton(
              text: 'Get In Touch',
              onPressed: onContactTap,
              isPrimary: false,
            ),
          ],
        ),
      ],
    );
  }
}

class _CTAButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isPrimary;

  const _CTAButton({
    required this.text,
    required this.onPressed,
    required this.isPrimary,
  });

  @override
  State<_CTAButton> createState() => _CTAButtonState();
}

class _CTAButtonState extends State<_CTAButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            decoration: BoxDecoration(
              gradient: widget.isPrimary
                  ? AppTheme.primaryGradient
                  : null,
              color: widget.isPrimary
                  ? null
                  : _isHovered
                      ? (isDark ? Colors.white.withValues(alpha:0.08) : Colors.black.withValues(alpha:0.05))
                      : Colors.transparent,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: widget.isPrimary
                    ? Colors.transparent
                    : (isDark ? Colors.white24 : Colors.black12),
                width: 1.5,
              ),
              boxShadow: widget.isPrimary && _isHovered
                  ? AppTheme.getPremiumShadow(context)
                  : null,
            ),
            child: Text(
              widget.text,
              style: TextStyle(
                color: widget.isPrimary ? Colors.white : AppTheme.getTextPrimary(context),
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

class _ProfileImageWidget extends StatefulWidget {
  const _ProfileImageWidget();

  @override
  State<_ProfileImageWidget> createState() => _ProfileImageWidgetState();
}

class _ProfileImageWidgetState extends State<_ProfileImageWidget> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedScale(
        scale: _isHovered ? 1.03 : 1.0,
        duration: const Duration(milliseconds: 200),
        child: Container(
          width: 360,
          height: 360,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            boxShadow: _isHovered 
                ? AppTheme.getGlowShadow(context) 
                : AppTheme.getCardShadow(context),
            border: Border.all(
              color: AppTheme.getPrimary(context).withValues(alpha:  0.3),
              width: 2.0,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Image.asset(
              'assets/profile.png',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: AppTheme.getCardBg(context),
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.person,
                    size: 80,
                    color: AppTheme.getPrimary(context),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
