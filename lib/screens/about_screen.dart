import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../config/app_colors.dart';
import '../config/styles.dart';
import '../config/theme.dart';
import '../data/profile.dart';
import '../models/profile_model.dart';
import '../widgets/glass_card.dart';
import '../widgets/section_title.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({Key? key}) : super(key: key);

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: theme.brightness == Brightness.dark
                ? [AppColors.darkBackground, AppColors.darkSurface]
                : [AppColors.lightBackground, AppColors.lightSurface],
          ),
        ),
        child: SingleChildScrollView(
          controller: _scrollController,
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 40),
              _buildAboutSection(),
              const SizedBox(height: 60),
              _buildEducationTimeline(),
              const SizedBox(height: 60),
              _buildGoalsSection(),
              const SizedBox(height: 60),
              _buildHobbiesSection(),
              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: const SectionTitle(
        title: 'About Me',
        subtitle: 'Get to know me better',
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildAboutSection() {
    return FutureBuilder<Profile>(
      future: ProfileService.getProfileData(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final profile = snapshot.data!;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: GlassCard(
              padding: const EdgeInsets.all(32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profile.about,
                    style: AppStyles.bodyLarge.copyWith(
                      color: Theme.of(context).colorScheme.onBackground,
                      height: 1.6,
                    ),
                  ).animate()
                    .fadeIn(duration: 800.ms)
                    .slideY(begin: 0.3, end: 0),
                ],
              ),
            ),
          );
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  Widget _buildEducationTimeline() {
    return FutureBuilder<Profile>(
      future: ProfileService.getProfileData(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final education = snapshot.data!.education;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              children: [
                const SectionTitle(
                  title: 'Education',
                  subtitle: 'My academic journey',
                ),
                const SizedBox(height: 32),
                GlassCard(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    children: education.asMap().entries.map((entry) {
                      final index = entry.key;
                      final edu = entry.value;
                      final isLast = index == education.length - 1;
                      
                      return Column(
                        children: [
                          _EducationTimelineItem(
                            education: edu,
                            isLast: isLast,
                            animationDelay: Duration(milliseconds: index * 200),
                          ),
                          if (!isLast) const SizedBox(height: 32),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          );
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  Widget _buildGoalsSection() {
    return FutureBuilder<Profile>(
      future: ProfileService.getProfileData(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final profile = snapshot.data!;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              children: [
                const SectionTitle(
                  title: 'Goals & Aspirations',
                  subtitle: 'What drives me forward',
                ),
                const SizedBox(height: 32),
                Column(
                  children: [
                    _GoalsCard(
                      title: 'Business Goals',
                      goals: profile.businessGoals,
                      icon: Icons.business,
                      color: AppColors.neonBlue,
                      animationDelay: Duration.zero,
                    ),
                    const SizedBox(height: 16),
                    _GoalsCard(
                      title: 'Investment Goals',
                      goals: profile.investmentGoals,
                      icon: Icons.trending_up,
                      color: AppColors.neonGreen,
                      animationDelay: const Duration(milliseconds: 200),
                    ),
                  ],
                ),
              ],
            ),
          );
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  Widget _buildHobbiesSection() {
    return FutureBuilder<Profile>(
      future: ProfileService.getProfileData(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final hobbies = snapshot.data!.hobbies;
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              children: [
                const SectionTitle(
                  title: 'Hobbies & Interests',
                  subtitle: 'What I enjoy outside of coding',
                ),
                const SizedBox(height: 32),
                GlassCard(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    children: [
                      SizedBox(
                        height: 120,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: hobbies.length,
                          itemBuilder: (context, index) {
                            final hobby = hobbies[index];
                            return _HobbyChip(
                              hobby: hobby,
                              animationDelay: Duration(milliseconds: index * 100),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }
        return const Center(child: CircularProgressIndicator());
      },
    );
  }
}

class _EducationTimelineItem extends StatelessWidget {
  final Education education;
  final bool isLast;
  final Duration animationDelay;

  const _EducationTimelineItem({
    required this.education,
    required this.isLast,
    required this.animationDelay,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline Dot
        Column(
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppTheme.primaryGradient,
                border: Border.all(
                  color: theme.colorScheme.primary.withOpacity(0.3),
                  width: 2,
                ),
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 80,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      theme.colorScheme.primary.withOpacity(0.3),
                      theme.colorScheme.primary.withOpacity(0.1),
                    ],
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(width: 20),
        // Content
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                education.degree,
                style: AppStyles.heading3.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                education.institution,
                style: AppStyles.bodyLarge.copyWith(
                  color: theme.colorScheme.onBackground,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                education.period,
                style: AppStyles.bodyMedium.copyWith(
                  color: theme.colorScheme.onBackground.withOpacity(0.7),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                education.description,
                style: AppStyles.bodyMedium.copyWith(
                  color: theme.colorScheme.onBackground.withOpacity(0.8),
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    ).animate()
      .animate(delay: animationDelay)
      .fadeIn(duration: 600.ms)
      .slideX(begin: -0.3, end: 0);
  }
}

class _GoalsCard extends StatelessWidget {
  final String title;
  final List<String> goals;
  final IconData icon;
  final Color color;
  final Duration animationDelay;

  const _GoalsCard({
    required this.title,
    required this.goals,
    required this.icon,
    required this.color,
    required this.animationDelay,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return GlassCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                color: color,
                size: 24,
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: AppStyles.heading3.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...goals.asMap().entries.map((entry) {
            final index = entry.key;
            final goal = entry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.only(top: 6),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: color,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      goal,
                      style: AppStyles.bodyMedium.copyWith(
                        color: theme.colorScheme.onBackground,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    ).animate()
      .animate(delay: animationDelay)
      .fadeIn(duration: 600.ms)
      .scale(
        duration: 600.ms,
        begin: const Offset(0.9, 0.9),
        end: const Offset(1.0, 1.0),
        curve: Curves.elasticOut,
      );
  }
}

class _HobbyChip extends StatelessWidget {
  final String hobby;
  final Duration animationDelay;

  const _HobbyChip({
    required this.hobby,
    required this.animationDelay,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary.withOpacity(0.1),
            theme.colorScheme.secondary.withOpacity(0.1),
          ],
        ),
        border: Border.all(
          color: theme.colorScheme.primary.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite,
            color: theme.colorScheme.primary,
            size: 24,
          ),
          const SizedBox(height: 8),
          Text(
            hobby,
            style: AppStyles.bodyMedium.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ).animate()
      .animate(delay: animationDelay)
      .fadeIn(duration: 600.ms)
      .scale(
        duration: 600.ms,
        begin: const Offset(0.8, 0.8),
        end: const Offset(1.0, 1.0),
        curve: Curves.elasticOut,
      );
  }
}
