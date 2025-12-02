import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../config/app_colors.dart';
import '../config/styles.dart';
import '../config/theme.dart';
import '../models/skill_model.dart';

class SkillBar extends StatelessWidget {
  final Skill skill;
  final bool showAnimation;
  final Duration animationDelay;

  const SkillBar({
    Key? key,
    required this.skill,
    this.showAnimation = true,
    this.animationDelay = Duration.zero,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              skill.name,
              style: AppStyles.bodyMedium.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurface,
              ),
            ),
            Text(
              '${skill.percentage}%',
              style: AppStyles.bodySmall.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          height: 8,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
          ),
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: theme.colorScheme.onSurface.withOpacity(0.7).withValues(alpha: 0.7),
                ),
              ),
              if (showAnimation)
                TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0.0, end: skill.percentage / 100.0),
                  duration: const Duration(milliseconds: 1200),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, child) {
                    return FractionallySizedBox(
                      widthFactor: value,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          gradient: AppTheme.primaryGradient,
                          boxShadow: [
                            BoxShadow(
                              color: theme.colorScheme.primary.withOpacity(0.3).withValues(alpha: 0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ).animate()
                    .animate(delay: animationDelay)
                    .slideX(
                      begin: -0.5,
                      end: 0,
                      duration: 800.ms,
                      curve: Curves.easeOutCubic,
                    )
              else
                FractionallySizedBox(
                  widthFactor: skill.percentage / 100.0,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      gradient: AppTheme.primaryGradient,
                      boxShadow: [
                        BoxShadow(
                          color: theme.colorScheme.primary.withOpacity(0.3).withValues(alpha: 0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        if (skill.keywords.isNotEmpty) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 4,
            runSpacing: 4,
            children: skill.keywords.map((keyword) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: theme.colorScheme.onSurface.withOpacity(0.7).withValues(alpha: 0.7),
                  border: Border.all(
                    color: theme.colorScheme.primary.withOpacity(0.3).withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Text(
                  keyword,
                  style: AppStyles.bodySmall.copyWith(
                    color: theme.colorScheme.primary,
                    fontSize: 10,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ],
    );
  }
}

class SkillCategoryChip extends StatelessWidget {
  final SkillCategory category;
  final bool isSelected;
  final VoidCallback onTap;

  const SkillCategoryChip({
    Key? key,
    required this.category,
    this.isSelected = false,
    required this.onTap,
  }) : super(key: key);

  String get categoryDisplayName {
    switch (category) {
      case SkillCategory.frontend:
        return 'Frontend';
      case SkillCategory.backend:
        return 'Backend';
      case SkillCategory.language:
        return 'Languages';
      case SkillCategory.tool:
        return 'Tools';
      case SkillCategory.softSkill:
        return 'Soft Skills';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return FilterChip(
      label: Text(categoryDisplayName),
      selected: isSelected,
      onSelected: (_) => onTap(),
      backgroundColor: theme.colorScheme.surface,
      selectedColor: theme.colorScheme.primary.withOpacity(0.2),
      checkmarkColor: theme.colorScheme.primary,
      labelStyle: TextStyle(
        color: isSelected ? theme.colorScheme.primary : theme.colorScheme.onSurface,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isSelected ? theme.colorScheme.primary : theme.colorScheme.outline,
          width: isSelected ? 2 : 1,
        ),
      ),
    );
  }
}
