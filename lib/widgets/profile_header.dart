import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../config/app_colors.dart';
import '../config/styles.dart';
import '../config/theme.dart';
import '../models/profile_model.dart';

class ProfileHeader extends StatelessWidget {
  final Profile profile;
  final bool showAnimation;
  final Duration animationDelay;

  const ProfileHeader({
    Key? key,
    required this.profile,
    this.showAnimation = true,
    this.animationDelay = Duration.zero,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return Column(
      children: [
        // Profile Image with Glow Effect
        Hero(
          tag: 'profile-image',
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: theme.colorScheme.primary.withOpacity(0.3).withValues(alpha: 0.3),
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: theme.colorScheme.primary.withOpacity(0.3).withValues(alpha: 0.3),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
                BoxShadow(
                  color: theme.colorScheme.primary.withOpacity(0.1).withValues(alpha: 0.1),
                  blurRadius: 40,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: ClipOval(
              child: Container(
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                ),
                child: profile.photo.startsWith('http')
                    ? Container(
                        decoration: BoxDecoration(
                          gradient: AppTheme.primaryGradient,
                        ),
                        child: Icon(
                          Icons.person,
                          size: 60,
                          color: Colors.white.withOpacity(0.7),
                        ),
                      )
                    : Icon(
                        Icons.person,
                        size: 60,
                        color: Colors.white.withOpacity(0.8),
                      ),
              ),
            ),
          ),
        ).animate()
          .animate(delay: animationDelay)
          .scale(
            duration: 800.ms,
            begin: const Offset(0.8, 0.8),
            end: const Offset(1.0, 1.0),
            curve: Curves.elasticOut,
          )
          .fadeIn(duration: 600.ms),
        
        const SizedBox(height: 24),
        
        // Name and Title
        Column(
          children: [
            Text(
              profile.name,
              textAlign: TextAlign.center,
              style: AppStyles.heading1.copyWith(
                color: theme.colorScheme.onBackground,
                fontWeight: FontWeight.bold,
              ),
            ).animate()
              .animate(delay: animationDelay + 200.ms)
              .fadeIn(duration: 600.ms)
              .slideY(begin: 0.3, end: 0),
            
            const SizedBox(height: 8),
            
            Text(
              profile.title,
              textAlign: TextAlign.center,
              style: AppStyles.bodyLarge.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w500,
              ),
            ).animate()
              .animate(delay: animationDelay + 400.ms)
              .fadeIn(duration: 600.ms)
              .slideY(begin: 0.3, end: 0),
            
            const SizedBox(height: 16),
            
            // Animated Tagline
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [
                    theme.colorScheme.primary.withOpacity(0.1),
                    theme.colorScheme.secondary.withOpacity(0.1),
                  ],
                ),
                border: Border.all(
                  color: theme.colorScheme.primary.withOpacity(0.2),
                  width: 1,
                ),
              ),
              child: Text(
                profile.tagline,
                textAlign: TextAlign.center,
                style: AppStyles.bodyMedium.copyWith(
                  color: theme.colorScheme.primary,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ).animate()
              .animate(delay: animationDelay + 600.ms)
              .fadeIn(duration: 600.ms)
              .slideY(begin: 0.3, end: 0),
          ],
        ),
        
        const SizedBox(height: 32),
        
        // Location and Contact Info
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 20,
          runSpacing: 8,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.location_on,
                  size: 16,
                  color: theme.colorScheme.onSurface.withOpacity(0.6).withValues(alpha: 0.6),
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    profile.location,
                    style: AppStyles.bodySmall.copyWith(
                      color: theme.colorScheme.onSurface.withOpacity(0.6).withValues(alpha: 0.6),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.email,
                  size: 16,
                  color: theme.colorScheme.onSurface.withOpacity(0.6).withValues(alpha: 0.6),
                ),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    profile.email,
                    style: AppStyles.bodySmall.copyWith(
                      color: theme.colorScheme.onSurface.withOpacity(0.6).withValues(alpha: 0.6),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ).animate()
          .animate(delay: animationDelay + 800.ms)
          .fadeIn(duration: 600.ms)
          .slideY(begin: 0.3, end: 0),
      ],
    );
  }
}

class FloatingTechIcons extends StatefulWidget {
  @override
  State<FloatingTechIcons> createState() => _FloatingTechIconsState();
}

class _FloatingTechIconsState extends State<FloatingTechIcons>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final List<String> techIcons = [
    'flutter',
    'react',
    'nodejs',
    'python',
    'docker',
    'aws',
    'git',
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 300,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            children: List.generate(techIcons.length, (index) {
              final angle = (index * 360.0 / techIcons.length) + 
                          (_controller.value * 360.0);
              final radian = angle * 3.14159 / 180;
              final x = 120 * cos(radian);
              final y = 120 * sin(radian);
              
              return Positioned(
                left: 150 + x - 15,
                top: 150 + y - 15,
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.1).withValues(alpha: 0.1),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.primary.withOpacity(0.3).withValues(alpha: 0.3),
                      width: 1,
                    ),
                  ),
                  child: Icon(
                    Icons.code,
                    size: 16,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ).animate()
                  .animate(delay: Duration(milliseconds: index * 100))
                  .fadeIn(duration: 600.ms)
                  .scale(
                    duration: 600.ms,
                    begin: const Offset(0.5, 0.5),
                    end: const Offset(1.0, 1.0),
                    curve: Curves.elasticOut,
                  ),
              );
            }),
          );
        },
      ),
    );
  }
}

double cos(double radians) {
  return radians.cos();
}

double sin(double radians) {
  return radians.sin();
}

extension DoubleExtension on double {
  double cos() {
    // Simple approximation for demonstration
    return 1.0 - this * this / 2.0 + this * this * this * this / 24.0;
  }
  
  double sin() {
    // Simple approximation for demonstration
    return this - this * this * this / 6.0 + this * this * this * this * this / 120.0;
  }
}
