import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../config/app_colors.dart';
import '../config/styles.dart';
import '../main.dart';

class CustomNavigationBar extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomNavigationBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  _CustomNavigationBarState createState() => _CustomNavigationBarState();
}

class _CustomNavigationBarState extends State<CustomNavigationBar> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withOpacity(0.8),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: theme.colorScheme.primary.withOpacity(0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final screenWidth = constraints.maxWidth;
          
          // Calculate optimal layout based on screen width
          if (screenWidth < 360) {
            // Very small mobile - 3 icons per row, 2 rows
            return Column(
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceEvenly,
                  spacing: 4,
                  runSpacing: 4,
                  children: [
                    _buildCompactNavItem(Icons.home, widget.currentIndex == 0, () => widget.onTap(0), Duration.zero),
                    _buildCompactNavItem(Icons.person, widget.currentIndex == 1, () => widget.onTap(1), const Duration(milliseconds: 100)),
                    _buildCompactNavItem(Icons.psychology, widget.currentIndex == 2, () => widget.onTap(2), const Duration(milliseconds: 200)),
                  ],
                ),
                const SizedBox(height: 4),
                Wrap(
                  alignment: WrapAlignment.spaceEvenly,
                  spacing: 4,
                  runSpacing: 4,
                  children: [
                    _buildCompactNavItem(Icons.code, widget.currentIndex == 3, () => widget.onTap(3), const Duration(milliseconds: 300)),
                    _buildCompactNavItem(Icons.school, widget.currentIndex == 4, () => widget.onTap(4), const Duration(milliseconds: 400)),
                    _buildCompactNavItem(Icons.contact_mail, widget.currentIndex == 5, () => widget.onTap(5), const Duration(milliseconds: 500)),
                  ],
                ),
              ],
            );
          } else if (screenWidth < 480) {
            // Small mobile - icon only, single row
            return Wrap(
              alignment: WrapAlignment.spaceEvenly,
              spacing: 8,
              runSpacing: 4,
              children: [
                _buildCompactNavItem(Icons.home, widget.currentIndex == 0, () => widget.onTap(0), Duration.zero),
                _buildCompactNavItem(Icons.person, widget.currentIndex == 1, () => widget.onTap(1), const Duration(milliseconds: 100)),
                _buildCompactNavItem(Icons.psychology, widget.currentIndex == 2, () => widget.onTap(2), const Duration(milliseconds: 200)),
                _buildCompactNavItem(Icons.code, widget.currentIndex == 3, () => widget.onTap(3), const Duration(milliseconds: 300)),
                _buildCompactNavItem(Icons.school, widget.currentIndex == 4, () => widget.onTap(4), const Duration(milliseconds: 400)),
                _buildCompactNavItem(Icons.contact_mail, widget.currentIndex == 5, () => widget.onTap(5), const Duration(milliseconds: 500)),
              ],
            );
          } else if (screenWidth < 600) {
            // Medium mobile - smaller text and padding
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildResponsiveNavItem(Icons.home, 'Home', widget.currentIndex == 0, () => widget.onTap(0), Duration.zero, true),
                _buildResponsiveNavItem(Icons.person, 'About', widget.currentIndex == 1, () => widget.onTap(1), const Duration(milliseconds: 100), true),
                _buildResponsiveNavItem(Icons.psychology, 'Skills', widget.currentIndex == 2, () => widget.onTap(2), const Duration(milliseconds: 200), true),
                _buildResponsiveNavItem(Icons.code, 'Projects', widget.currentIndex == 3, () => widget.onTap(3), const Duration(milliseconds: 300), true),
                _buildResponsiveNavItem(Icons.school, 'Certs', widget.currentIndex == 4, () => widget.onTap(4), const Duration(milliseconds: 400), true),
                _buildResponsiveNavItem(Icons.contact_mail, 'Contact', widget.currentIndex == 5, () => widget.onTap(5), const Duration(milliseconds: 500), true),
              ],
            );
          } else {
            // Tablet and desktop - full size
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Flexible(child: _buildResponsiveNavItem(Icons.home, 'Home', widget.currentIndex == 0, () => widget.onTap(0), Duration.zero, false)),
                Flexible(child: _buildResponsiveNavItem(Icons.person, 'About', widget.currentIndex == 1, () => widget.onTap(1), const Duration(milliseconds: 100), false)),
                Flexible(child: _buildResponsiveNavItem(Icons.psychology, 'Skills', widget.currentIndex == 2, () => widget.onTap(2), const Duration(milliseconds: 200), false)),
                Flexible(child: _buildResponsiveNavItem(Icons.code, 'Projects', widget.currentIndex == 3, () => widget.onTap(3), const Duration(milliseconds: 300), false)),
                Flexible(child: _buildResponsiveNavItem(Icons.school, 'Certificates', widget.currentIndex == 4, () => widget.onTap(4), const Duration(milliseconds: 400), false)),
                Flexible(child: _buildResponsiveNavItem(Icons.contact_mail, 'Contact', widget.currentIndex == 5, () => widget.onTap(5), const Duration(milliseconds: 500), false)),
              ],
            );
          }
        },
      ),
    );
  }

  Widget _buildCompactNavItem(IconData icon, bool isSelected, VoidCallback onTap, Duration animationDelay) {
    final theme = Theme.of(context);
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: isSelected 
              ? theme.colorScheme.primary.withOpacity(0.1)
              : Colors.transparent,
        ),
        child: Icon(
          icon,
          size: 20,
          color: isSelected 
              ? theme.colorScheme.primary
              : theme.colorScheme.onBackground.withOpacity(0.6),
        ),
      ).animate(delay: animationDelay)
        .fadeIn(duration: 300.ms)
        .scale(
          duration: 300.ms,
          begin: const Offset(0.8, 0.8),
          end: const Offset(1.0, 1.0),
          curve: Curves.elasticOut,
        ),
    );
  }

  Widget _buildResponsiveNavItem(IconData icon, String label, bool isSelected, VoidCallback onTap, Duration animationDelay, bool isCompact) {
    final theme = Theme.of(context);
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isCompact ? 8 : 12, 
          vertical: isCompact ? 6 : 8
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(isCompact ? 12 : 16),
          color: isSelected 
              ? theme.colorScheme.primary.withOpacity(0.1)
              : Colors.transparent,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: isCompact ? 18 : 20,
              color: isSelected 
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onBackground.withOpacity(0.6),
            ),
            if (!isCompact) ...[
              const SizedBox(height: 2),
              Text(
                label,
                style: AppStyles.bodySmall.copyWith(
                  color: isSelected 
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onBackground.withOpacity(0.6),
                  fontSize: isCompact ? 9 : 10,
                ),
              ),
            ],
          ],
        ),
      ).animate(delay: animationDelay)
        .fadeIn(duration: 300.ms)
        .scale(
          duration: 300.ms,
          begin: const Offset(0.8, 0.8),
          end: const Offset(1.0, 1.0),
          curve: Curves.elasticOut,
        ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final Duration animationDelay;

  const _NavItem({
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
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: isSelected 
              ? theme.colorScheme.primary.withOpacity(0.1)
              : Colors.transparent,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 24,
              color: isSelected 
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurface.withOpacity(0.6).withValues(alpha: 0.6),
            ),
            const SizedBox(height: 4),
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

class FloatingAppBar extends StatelessWidget {
  final String title;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final List<Widget>? actions;

  const FloatingAppBar({
    Key? key,
    required this.title,
    this.showBackButton = false,
    this.onBackPressed,
    this.actions,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      height: 100,
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: theme.colorScheme.surface.withOpacity(0.9),
        border: Border.all(
          color: theme.colorScheme.outline.withOpacity(0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          if (showBackButton) ...[
            const SizedBox(width: 16),
            IconButton(
              onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
              icon: Icon(
                Icons.arrow_back,
                color: theme.colorScheme.primary,
              ),
            ),
          ] else ...[
            const SizedBox(width: 24),
          ],
          Expanded(
            child: Text(
              title,
              style: AppStyles.heading2.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          if (actions != null) ...[
            ...actions!,
            const SizedBox(width: 16),
          ] else ...[
            // Theme Toggle
            Consumer<ThemeNotifier>(
              builder: (context, themeNotifier, child) {
                return IconButton(
                  onPressed: themeNotifier.toggleTheme,
                  icon: Icon(
                    themeNotifier.isDarkMode 
                        ? Icons.light_mode 
                        : Icons.dark_mode,
                    color: theme.colorScheme.primary,
                  ),
                );
              },
            ),
            const SizedBox(width: 16),
          ],
        ],
      ),
    ).animate()
      .fadeIn(duration: 600.ms)
      .slideY(begin: -0.3, end: 0);
  }
}

class GlassAppBar extends StatelessWidget {
  final String title;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final List<Widget>? actions;

  const GlassAppBar({
    Key? key,
    required this.title,
    this.showBackButton = false,
    this.onBackPressed,
    this.actions,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      height: 80,
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: theme.colorScheme.surface.withOpacity(0.1),
        border: Border.all(
          color: theme.colorScheme.outline.withOpacity(0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          if (showBackButton) ...[
            const SizedBox(width: 16),
            IconButton(
              onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
              icon: Icon(
                Icons.arrow_back,
                color: theme.colorScheme.onSurface,
              ),
            ),
          ] else ...[
            const SizedBox(width: 24),
          ],
          Expanded(
            child: Text(
              title,
              style: AppStyles.heading2.copyWith(
                color: theme.colorScheme.onSurface,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          if (actions != null) ...[
            ...actions!,
            const SizedBox(width: 16),
          ] else ...[
            // Theme Toggle
            Consumer<ThemeNotifier>(
              builder: (context, themeNotifier, child) {
                return IconButton(
                  onPressed: themeNotifier.toggleTheme,
                  icon: Icon(
                    themeNotifier.isDarkMode 
                        ? Icons.light_mode 
                        : Icons.dark_mode,
                    color: theme.colorScheme.onSurface,
                  ),
                );
              },
            ),
            const SizedBox(width: 16),
          ],
        ],
      ),
    ).animate()
      .fadeIn(duration: 600.ms)
      .slideY(begin: -0.3, end: 0);
  }
}
