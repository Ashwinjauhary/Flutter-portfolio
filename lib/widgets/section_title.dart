import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../config/styles.dart';
import '../config/theme.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  final TextAlign textAlign;
  final bool showGradient;
  final bool showUnderline;
  final bool showAnimation;
  final Duration animationDelay;

  const SectionTitle({
    Key? key,
    required this.title,
    this.subtitle,
    this.textAlign = TextAlign.center,
    this.showGradient = true,
    this.showUnderline = true,
    this.showAnimation = true,
    this.animationDelay = Duration.zero,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    Widget titleWidget = Text(
      title,
      textAlign: textAlign,
      style: AppStyles.heading2.copyWith(
        color: showGradient ? null : theme.colorScheme.primary,
        fontWeight: FontWeight.bold,
      ),
    );

    if (showGradient) {
      titleWidget = ShaderMask(
        shaderCallback: (bounds) => AppTheme.primaryGradient.createShader(bounds),
        child: titleWidget,
      );
    }

    Widget content = Column(
      crossAxisAlignment: textAlign == TextAlign.center 
          ? CrossAxisAlignment.center 
          : CrossAxisAlignment.start,
      children: [
        titleWidget,
        if (showUnderline) ...[
          const SizedBox(height: 8),
          Container(
            height: 3,
            width: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2),
              gradient: AppTheme.primaryGradient,
            ),
          ),
        ],
        if (subtitle != null) ...[
          const SizedBox(height: 16),
          Text(
            subtitle!,
            textAlign: textAlign,
            style: AppStyles.bodyMedium.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.7).withValues(alpha: 0.7),
            ),
          ),
        ],
      ],
    );

    if (showAnimation) {
      content = content.animate()
        .animate(delay: animationDelay)
        .fadeIn(duration: 600.ms, curve: Curves.easeOutCubic)
        .slideY(begin: 0.3, end: 0, duration: 600.ms, curve: Curves.easeOutCubic);
    }

    return content;
  }
}

class AnimatedSectionTitle extends StatefulWidget {
  final String title;
  final String? subtitle;
  final TextAlign textAlign;
  final bool showGradient;
  final bool showUnderline;

  const AnimatedSectionTitle({
    Key? key,
    required this.title,
    this.subtitle,
    this.textAlign = TextAlign.center,
    this.showGradient = true,
    this.showUnderline = true,
  }) : super(key: key);

  @override
  State<AnimatedSectionTitle> createState() => _AnimatedSectionTitleState();
}

class _AnimatedSectionTitleState extends State<AnimatedSectionTitle> 
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeInAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeInAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    Widget titleWidget = Text(
      widget.title,
      textAlign: widget.textAlign,
      style: AppStyles.heading2.copyWith(
        color: widget.showGradient ? null : theme.colorScheme.primary,
        fontWeight: FontWeight.bold,
      ),
    );

    if (widget.showGradient) {
      titleWidget = ShaderMask(
        shaderCallback: (bounds) => AppTheme.primaryGradient.createShader(bounds),
        child: titleWidget,
      );
    }

    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeInAnimation,
        child: Column(
          crossAxisAlignment: widget.textAlign == TextAlign.center 
              ? CrossAxisAlignment.center 
              : CrossAxisAlignment.start,
          children: [
            titleWidget,
            if (widget.showUnderline) ...[
              const SizedBox(height: 8),
              Container(
                height: 3,
                width: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                  gradient: AppTheme.primaryGradient,
                ),
              ),
            ],
            if (widget.subtitle != null) ...[
              const SizedBox(height: 16),
              Text(
                widget.subtitle!,
                textAlign: widget.textAlign,
                style: AppStyles.bodyMedium.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.7).withValues(alpha: 0.7),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
