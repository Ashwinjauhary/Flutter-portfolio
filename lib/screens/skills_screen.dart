import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../config/app_colors.dart';
import '../config/styles.dart';
import '../data/skills.dart';
import '../models/skill_model.dart';
import '../widgets/glass_card.dart';
import '../widgets/skill_bar.dart';
import '../widgets/section_title.dart';

class SkillsScreen extends StatefulWidget {
  const SkillsScreen({Key? key}) : super(key: key);

  @override
  State<SkillsScreen> createState() => _SkillsScreenState();
}

class _SkillsScreenState extends State<SkillsScreen> {
  SkillCategory? _selectedCategory;
  List<Skill> _allSkills = [];
  List<Skill> _filteredSkills = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSkills();
  }

  Future<void> _loadSkills() async {
    try {
      final skills = await SkillService.getSkillsData();
      setState(() {
        _allSkills = skills;
        _filteredSkills = skills;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _filterSkills(SkillCategory? category) {
    setState(() {
      _selectedCategory = category;
      if (category == null) {
        _filteredSkills = _allSkills;
      } else {
        _filteredSkills = _allSkills.where((skill) => skill.category == category).toList();
      }
    });
  }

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
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 40),
              _buildCategoryChips(),
              const SizedBox(height: 40),
              _buildSkillsList(),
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
        title: 'Skills & Expertise',
        subtitle: 'Technologies I work with',
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildCategoryChips() {
    final categories = [
      SkillCategory.frontend,
      SkillCategory.backend,
      SkillCategory.language,
      SkillCategory.tool,
      SkillCategory.softSkill,
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: GlassCard(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Filter by Category',
              style: AppStyles.heading3.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                // All Categories Chip
                FilterChip(
                  label: const Text('All Skills'),
                  selected: _selectedCategory == null,
                  onSelected: (_) => _filterSkills(null),
                  backgroundColor: Theme.of(context).colorScheme.surface,
                  selectedColor: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                  checkmarkColor: Theme.of(context).colorScheme.primary,
                  labelStyle: TextStyle(
                    color: _selectedCategory == null 
                        ? Theme.of(context).colorScheme.primary 
                        : Theme.of(context).colorScheme.onSurface,
                    fontWeight: _selectedCategory == null ? FontWeight.w600 : FontWeight.normal,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    side: BorderSide(
                      color: _selectedCategory == null 
                          ? Theme.of(context).colorScheme.primary 
                          : Theme.of(context).colorScheme.outline,
                      width: _selectedCategory == null ? 2 : 1,
                    ),
                  ),
                ),
                // Category Chips
                ...categories.map((category) {
                  return SkillCategoryChip(
                    category: category,
                    isSelected: _selectedCategory == category,
                    onTap: () => _filterSkills(category),
                  );
                }).toList(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillsList() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_filteredSkills.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(40),
        child: GlassCard(
          padding: const EdgeInsets.all(32),
          child: Column(
            children: [
              Icon(
                Icons.search_off,
                size: 64,
                color: Theme.of(context).colorScheme.onBackground.withOpacity(0.3),
              ),
              const SizedBox(height: 16),
              Text(
                'No skills found in this category',
                style: AppStyles.bodyLarge.copyWith(
                  color: Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: GlassCard(
        padding: const EdgeInsets.all(32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_filteredSkills.length} Skills',
                  style: AppStyles.bodyLarge.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (_selectedCategory != null)
                  IconButton(
                    onPressed: () => _filterSkills(null),
                    icon: Icon(
                      Icons.clear,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 24),
            ..._filteredSkills.asMap().entries.map((entry) {
              final index = entry.key;
              final skill = entry.value;
              return Padding(
                padding: EdgeInsets.only(bottom: index < _filteredSkills.length - 1 ? 32 : 0),
                child: SkillBar(
                  skill: skill,
                  showAnimation: true,
                  animationDelay: Duration(milliseconds: index * 100),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}

class _SkillStatsCard extends StatelessWidget {
  final List<Skill> skills;
  final Duration animationDelay;

  const _SkillStatsCard({
    required this.skills,
    required this.animationDelay,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    // Calculate stats
    final frontendSkills = skills.where((s) => s.category == SkillCategory.frontend).length;
    final backendSkills = skills.where((s) => s.category == SkillCategory.backend).length;
    final languageSkills = skills.where((s) => s.category == SkillCategory.language).length;
    final toolSkills = skills.where((s) => s.category == SkillCategory.tool).length;
    final softSkills = skills.where((s) => s.category == SkillCategory.softSkill).length;
    
    final stats = [
      {'label': 'Frontend', 'value': frontendSkills, 'icon': Icons.web},
      {'label': 'Backend', 'value': backendSkills, 'icon': Icons.dns},
      {'label': 'Languages', 'value': languageSkills, 'icon': Icons.code},
      {'label': 'Tools', 'value': toolSkills, 'icon': Icons.build},
      {'label': 'Soft Skills', 'value': softSkills, 'icon': Icons.psychology},
    ];

    return GlassCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Skill Distribution',
            style: AppStyles.heading3.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 2,
            ),
            itemCount: stats.length,
            itemBuilder: (context, index) {
              final stat = stats[index];
              final value = stat['value'] as int;
              final label = stat['label'] as String;
              final icon = stat['icon'] as IconData;
              
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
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
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Icon(
                        icon,
                        color: theme.colorScheme.primary,
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '$value',
                              style: AppStyles.heading3.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              label,
                              style: AppStyles.bodySmall.copyWith(
                                color: theme.colorScheme.onBackground.withOpacity(0.7),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ).animate()
                .animate(delay: animationDelay + Duration(milliseconds: index * 50))
                .fadeIn(duration: 400.ms)
                .scale(
                  duration: 400.ms,
                  begin: const Offset(0.8, 0.8),
                  end: const Offset(1.0, 1.0),
                  curve: Curves.elasticOut,
                );
            },
          ),
        ],
      ),
    );
  }
}
