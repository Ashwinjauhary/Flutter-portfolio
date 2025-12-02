import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../config/app_colors.dart';
import '../config/styles.dart';
import '../main.dart';

class ThemeToggle extends StatelessWidget {
  final bool showLabel;
  final double size;
  final Duration animationDelay;

  const ThemeToggle({
    Key? key,
    this.showLabel = false,
    this.size = 40,
    this.animationDelay = Duration.zero,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeNotifier>(
      builder: (context, themeNotifier, child) {
        return GestureDetector(
          onTap: themeNotifier.toggleTheme,
          child: Container(
            width: showLabel ? null : size,
            height: size,
            padding: showLabel ? const EdgeInsets.symmetric(horizontal: 12, vertical: 8) : null,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(showLabel ? 20 : size / 2),
              gradient: LinearGradient(
                colors: themeNotifier.isDarkMode
                    ? [AppColors.darkPrimary, AppColors.darkSecondary]
                    : [AppColors.lightPrimary, AppColors.lightSecondary],
              ),
              boxShadow: [
                BoxShadow(
                  color: (themeNotifier.isDarkMode ? AppColors.darkPrimary : AppColors.lightPrimary).withOpacity(0.3),
                  blurRadius: 12,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: Icon(
                    themeNotifier.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                    key: ValueKey(themeNotifier.isDarkMode),
                    color: Colors.white,
                    size: showLabel ? 20 : size * 0.6,
                  ),
                ),
                if (showLabel) ...[
                  const SizedBox(width: 8),
                  Text(
                    themeNotifier.isDarkMode ? 'Dark' : 'Light',
                    style: AppStyles.bodySmall.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ).animate()
          .animate(delay: animationDelay)
          .fadeIn(duration: 400.ms)
          .scale(
            duration: 400.ms,
            begin: const Offset(0.8, 0.8),
            end: const Offset(1.0, 1.0),
            curve: Curves.elasticOut,
          );
      },
    );
  }
}

class FloatingThemeToggle extends StatelessWidget {
  final Duration animationDelay;

  const FloatingThemeToggle({
    Key? key,
    this.animationDelay = Duration.zero,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeNotifier>(
      builder: (context, themeNotifier, child) {
        return Positioned(
          top: 100,
          right: 20,
          child: GestureDetector(
            onTap: themeNotifier.toggleTheme,
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: themeNotifier.isDarkMode
                      ? [AppColors.darkPrimary, AppColors.darkSecondary]
                      : [AppColors.lightPrimary, AppColors.lightSecondary],
                ),
                boxShadow: [
                  BoxShadow(
                    color: (themeNotifier.isDarkMode ? AppColors.darkPrimary : AppColors.lightPrimary).withOpacity(0.4).withValues(alpha: 0.4),
                    blurRadius: 20,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Icon(
                  themeNotifier.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  key: ValueKey(themeNotifier.isDarkMode),
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ),
          ).animate()
            .animate(delay: animationDelay)
            .fadeIn(duration: 600.ms)
            .scale(
              duration: 600.ms,
              begin: const Offset(0.5, 0.5),
              end: const Offset(1.0, 1.0),
              curve: Curves.elasticOut,
            )
            .then()
            .animate()
            .shimmer(
              duration: 2000.ms,
              delay: 1000.ms,
            ),
        );
      },
    );
  }
}

class AutoThemeToggle extends StatefulWidget {
  final Duration animationDelay;

  const AutoThemeToggle({
    Key? key,
    this.animationDelay = Duration.zero,
  }) : super(key: key);

  @override
  State<AutoThemeToggle> createState() => _AutoThemeToggleState();
}

class _AutoThemeToggleState extends State<AutoThemeToggle> {
  bool _isAuto = true;

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeNotifier>(
      builder: (context, themeNotifier, child) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Theme.of(context).colorScheme.surface.withOpacity(0.9).withValues(alpha: 0.9),
            border: Border.all(
              color: Theme.of(context).colorScheme.outline.withOpacity(0.3).withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Auto Mode
              _ThemeModeButton(
                icon: Icons.brightness_auto,
                label: 'Auto',
                isSelected: _isAuto,
                onTap: () {
                  setState(() {
                    _isAuto = true;
                  });
                  themeNotifier.setTheme(ThemeMode.system);
                },
                animationDelay: widget.animationDelay,
              ),
              const SizedBox(width: 4),
              // Light Mode
              _ThemeModeButton(
                icon: Icons.light_mode,
                label: 'Light',
                isSelected: !_isAuto && !themeNotifier.isDarkMode,
                onTap: () {
                  setState(() {
                    _isAuto = false;
                  });
                  themeNotifier.setTheme(ThemeMode.light);
                },
                animationDelay: widget.animationDelay + 100.ms,
              ),
              const SizedBox(width: 4),
              // Dark Mode
              _ThemeModeButton(
                icon: Icons.dark_mode,
                label: 'Dark',
                isSelected: !_isAuto && themeNotifier.isDarkMode,
                onTap: () {
                  setState(() {
                    _isAuto = false;
                  });
                  themeNotifier.setTheme(ThemeMode.dark);
                },
                animationDelay: widget.animationDelay + 200.ms,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ThemeModeButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Duration animationDelay;

  const _ThemeModeButton({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.animationDelay,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: isSelected 
              ? theme.colorScheme.primary.withOpacity(0.2).withValues(alpha: 0.2)
              : Colors.transparent,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 16,
              color: isSelected 
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurface.withOpacity(0.6).withValues(alpha: 0.6),
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: AppStyles.bodySmall.copyWith(
                color: isSelected 
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurface.withOpacity(0.6).withValues(alpha: 0.6),
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    ).animate()
      .animate(delay: animationDelay)
      .fadeIn(duration: 400.ms)
      .scale(
        duration: 400.ms,
        begin: const Offset(0.8, 0.8),
        end: const Offset(1.0, 1.0),
        curve: Curves.elasticOut,
      );
  }
}

class ThemeToggleCard extends StatelessWidget {
  final Duration animationDelay;

  const ThemeToggleCard({
    Key? key,
    this.animationDelay = Duration.zero,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeNotifier>(
      builder: (context, themeNotifier, child) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: themeNotifier.isDarkMode
                  ? [AppColors.darkSurface, AppColors.darkBackground]
                  : [AppColors.lightSurface, AppColors.lightBackground],
            ),
            border: Border.all(
              color: themeNotifier.isDarkMode
                  ? AppColors.darkGlassBorder
                  : AppColors.lightGlassBorder,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1).withValues(alpha: 0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Theme Preferences',
                style: AppStyles.heading3.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Current Theme',
                    style: AppStyles.bodyMedium.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                  ThemeToggle(showLabel: true),
                ],
              ),
              const SizedBox(height: 16),
              const AutoThemeToggle(),
            ],
          ),
        ).animate()
          .animate(delay: animationDelay)
          .fadeIn(duration: 600.ms)
          .slideY(begin: 0.3, end: 0);
      },
    );
  }
}
