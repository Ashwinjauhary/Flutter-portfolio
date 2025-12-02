import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../config/app_colors.dart';
import '../config/styles.dart';
import '../config/theme.dart';

class AnimatedButton extends StatefulWidget {
  final String text;
  final IconData? icon;
  final VoidCallback onPressed;
  final ButtonStyle? style;
  final bool showGradient;
  final bool showNeonEffect;
  final Color? neonColor;
  final bool enablePulse;
  final Duration animationDelay;

  const AnimatedButton({
    Key? key,
    required this.text,
    this.icon,
    required this.onPressed,
    this.style,
    this.showGradient = true,
    this.showNeonEffect = false,
    this.neonColor,
    this.enablePulse = false,
    this.animationDelay = Duration.zero,
  }) : super(key: key);

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    if (widget.enablePulse) {
      _pulseController = AnimationController(
        duration: const Duration(seconds: 2),
        vsync: this,
      );
      _pulseAnimation = Tween<double>(
        begin: 1.0,
        end: 1.1,
      ).animate(CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeInOut,
      ));
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    if (widget.enablePulse) {
      _pulseController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    Widget buttonChild = LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;
        final isMobile = screenWidth < 400;
        
        if (isMobile && widget.icon != null) {
          // Mobile with icon - show icon only or compact layout
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon!,
                size: 18,
                color: widget.showGradient 
                    ? Colors.white 
                    : theme.colorScheme.onPrimary,
              ),
              if (screenWidth > 320) ...[
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    widget.text,
                    style: AppStyles.buttonText.copyWith(
                      color: widget.showGradient 
                          ? Colors.white 
                          : theme.colorScheme.onPrimary,
                      fontSize: 12,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ],
            ],
          );
        } else {
          // Desktop or text-only button
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(
                  widget.icon,
                  size: 20,
                  color: widget.showGradient 
                      ? Colors.white 
                      : theme.colorScheme.onPrimary,
                ),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  widget.text,
                  style: AppStyles.buttonText.copyWith(
                    color: widget.showGradient 
                        ? Colors.white 
                        : theme.colorScheme.onPrimary,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          );
        }
      },
    );

    Widget button = ElevatedButton(
      onPressed: widget.onPressed,
      style: widget.style ?? ElevatedButton.styleFrom(
        backgroundColor: widget.showGradient 
            ? Colors.transparent 
            : theme.colorScheme.primary,
        foregroundColor: widget.showGradient 
            ? Colors.white 
            : theme.colorScheme.onPrimary,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: widget.showNeonEffect ? 0 : 4,
      ).copyWith(
        overlayColor: MaterialStateProperty.all(
          theme.colorScheme.primary.withOpacity(0.1).withValues(alpha: 0.1),
        ),
      ),
      child: buttonChild,
    );

    if (widget.showGradient) {
      button = Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: AppTheme.primaryGradient,
        ),
        child: button,
      );
    }

    if (widget.showNeonEffect) {
      button = Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: widget.neonColor ?? theme.colorScheme.primary,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: widget.neonColor ?? theme.colorScheme.primary,
              blurRadius: 20,
              spreadRadius: 1,
            ),
            BoxShadow(
              color: (widget.neonColor ?? theme.colorScheme.primary).withOpacity(0.5).withValues(alpha: 0.5),
              blurRadius: 40,
              spreadRadius: 0.5,
            ),
          ],
        ),
        child: button,
      );
    }

    Widget animatedButton = MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transform: Matrix4.identity()
            ..scale(_isPressed ? 0.95 : _isHovered ? 1.05 : 1.0),
          child: button,
        ),
      ),
    );

    if (widget.enablePulse) {
      animatedButton = AnimatedBuilder(
        animation: _pulseAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _pulseAnimation.value,
            child: animatedButton,
          );
        },
      );
    }

    return animatedButton.animate()
      .animate(delay: widget.animationDelay)
      .fadeIn(duration: 600.ms)
      .slideY(begin: 0.3, end: 0, duration: 600.ms);
  }
}

class NeonButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final VoidCallback onPressed;
  final Color neonColor;
  final bool enablePulse;
  final Duration animationDelay;

  const NeonButton({
    Key? key,
    required this.text,
    this.icon,
    required this.onPressed,
    required this.neonColor,
    this.enablePulse = false,
    this.animationDelay = Duration.zero,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedButton(
      text: text,
      icon: icon,
      onPressed: onPressed,
      showGradient: false,
      showNeonEffect: true,
      neonColor: neonColor,
      enablePulse: enablePulse,
      animationDelay: animationDelay,
    );
  }
}

class GradientButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final VoidCallback onPressed;
  final bool enablePulse;
  final Duration animationDelay;

  const GradientButton({
    Key? key,
    required this.text,
    this.icon,
    required this.onPressed,
    this.enablePulse = false,
    this.animationDelay = Duration.zero,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AnimatedButton(
      text: text,
      icon: icon,
      onPressed: onPressed,
      showGradient: true,
      enablePulse: enablePulse,
      animationDelay: animationDelay,
    );
  }
}

class IconButtonWithLabel extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final Color? color;
  final bool showAnimation;
  final Duration animationDelay;

  const IconButtonWithLabel({
    Key? key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.color,
    this.showAnimation = true,
    this.animationDelay = Duration.zero,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final buttonColor = color ?? theme.colorScheme.primary;
    
    Widget button = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: buttonColor.withOpacity(0.1).withValues(alpha: 0.1),
            border: Border.all(
              color: buttonColor.withOpacity(0.3).withValues(alpha: 0.3),
              width: 2,
            ),
          ),
          child: IconButton(
            onPressed: onPressed,
            icon: Icon(
              icon,
              color: buttonColor,
              size: 24,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: AppStyles.bodySmall.copyWith(
            color: buttonColor,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );

    if (showAnimation) {
      button = button.animate()
        .animate(delay: animationDelay)
        .fadeIn(duration: 600.ms)
        .scale(
          duration: 600.ms,
          begin: const Offset(0.8, 0.8),
          end: const Offset(1.0, 1.0),
          curve: Curves.elasticOut,
        );
    }

    return button;
  }
}
