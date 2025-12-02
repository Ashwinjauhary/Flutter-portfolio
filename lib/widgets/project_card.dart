import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../config/app_colors.dart';
import '../config/styles.dart';
import '../config/theme.dart';
import '../models/project_model.dart';
import 'glass_card.dart';

class ProjectCard extends StatefulWidget {
  final Project project;
  final bool enable3DEffect;
  final VoidCallback? onTap;

  const ProjectCard({
    Key? key,
    required this.project,
    this.enable3DEffect = true,
    this.onTap,
  }) : super(key: key);

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool isHovered = false;
  double tiltX = 0;
  double tiltY = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return GestureDetector(
      onTap: widget.onTap,
      onPanUpdate: widget.enable3DEffect ? (details) {
        final RenderBox box = context.findRenderObject() as RenderBox;
        final size = box.size;
        final centerX = size.width / 2;
        final centerY = size.height / 2;
        final x = details.localPosition.dx - centerX;
        final y = details.localPosition.dy - centerY;
        
        setState(() {
          tiltX = (y / centerY) * 0.1;
          tiltY = -(x / centerX) * 0.1;
        });
      } : null,
      onPanEnd: widget.enable3DEffect ? (_) {
        setState(() {
          tiltX = 0;
          tiltY = 0;
        });
      } : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001)
          ..rotateX(tiltX)
          ..rotateY(tiltY),
        child: GlassCard(
          padding: EdgeInsets.zero,
          onTap: widget.onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Project Image
              Expanded(
                flex: 3,
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    gradient: AppTheme.primaryGradient,
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: Icon(
                          Icons.code,
                          size: 60,
                          color: Colors.white.withOpacity(0.3).withValues(alpha: 0.3),
                        ),
                      ),
                      Positioned(
                        top: 12,
                        right: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: _getStatusColor().withOpacity(0.9).withValues(alpha: 0.9),
                          ),
                          child: Text(
                            _getStatusText(),
                            style: AppStyles.bodySmall.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Project Details
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.project.title,
                        style: AppStyles.cardTitle.copyWith(
                          color: theme.colorScheme.onSurface,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.project.description,
                        style: AppStyles.bodySmall.copyWith(
                          color: theme.colorScheme.onSurface.withOpacity(0.7).withValues(alpha: 0.7),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Spacer(),
                      // Tech Stack
                      Wrap(
                        spacing: 4,
                        runSpacing: 4,
                        children: widget.project.techStack.take(3).map((tech) {
                          return Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: theme.colorScheme.primary.withOpacity(0.1).withValues(alpha: 0.1),
                              border: Border.all(
                                color: theme.colorScheme.primary.withOpacity(0.3).withValues(alpha: 0.3),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              tech,
                              style: AppStyles.bodySmall.copyWith(
                                color: theme.colorScheme.primary,
                                fontSize: 9,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 12),
                      // Action Buttons
                      Row(
                        children: [
                          Expanded(
                            child: _ActionButton(
                              icon: Icons.code,
                              label: 'Code',
                              onTap: () => _launchUrl(widget.project.githubUrl),
                              color: theme.colorScheme.primary,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _ActionButton(
                              icon: Icons.launch,
                              label: 'Preview',
                              onTap: () => _launchUrl(widget.project.liveUrl),
                              color: AppColors.success,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ).animate().scale(
        duration: 300.ms,
        begin: const Offset(0.95, 0.95),
        end: const Offset(1.0, 1.0),
        curve: Curves.easeOutCubic,
      ).fadeIn(duration: 400.ms),
    );
  }

  Color _getStatusColor() {
    switch (widget.project.status) {
      case ProjectStatus.completed:
        return AppColors.success;
      case ProjectStatus.inProgress:
        return AppColors.warning;
      case ProjectStatus.planned:
        return AppColors.info;
    }
  }

  String _getStatusText() {
    switch (widget.project.status) {
      case ProjectStatus.completed:
        return 'Completed';
      case ProjectStatus.inProgress:
        return 'In Progress';
      case ProjectStatus.planned:
        return 'Planned';
    }
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: color.withOpacity(0.1).withValues(alpha: 0.1),
          border: Border.all(
            color: color.withOpacity(0.3).withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 16,
              color: color,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: AppStyles.bodySmall.copyWith(
                color: color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
