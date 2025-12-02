import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:math';
import '../config/app_colors.dart';
import '../config/styles.dart';
import '../config/theme.dart';
import '../data/profile.dart';
import '../models/profile_model.dart';
import '../widgets/glass_card.dart';
import '../widgets/profile_header.dart';
import '../widgets/animated_button.dart';
import '../widgets/section_title.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _backgroundController;
  late AnimationController _particleController;
  late AnimationController _gradientController;
  late Animation<double> _backgroundAnimation;
  late Animation<double> _particleAnimation;
  late Animation<double> _gradientAnimation;
  ScrollController _scrollController = ScrollController();
  double _scrollOffset = 0.0;

  @override
  void initState() {
    super.initState();
    _backgroundController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();
    
    _particleController = AnimationController(
      duration: const Duration(seconds: 15),
      vsync: this,
    )..repeat();
    
    _gradientController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat(reverse: true);
    
    _backgroundAnimation = Tween<double>(begin: 0, end: 1).animate(_backgroundController);
    _particleAnimation = Tween<double>(begin: 0, end: 1).animate(_particleController);
    _gradientAnimation = Tween<double>(begin: 0, end: 1).animate(_gradientController);
    
    _scrollController.addListener(() {
      setState(() {
        _scrollOffset = _scrollController.offset;
      });
    });
  }

  @override
  void dispose() {
    _backgroundController.dispose();
    _particleController.dispose();
    _gradientController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark ? [
              AppColors.darkBackground,
              AppColors.darkSurface,
              AppColors.darkBackground,
            ] : [
              AppColors.lightBackground,
              AppColors.lightSurface,
              AppColors.lightBackground,
            ],
          ),
        ),
        child: Stack(
          children: [
            // Animated Background
            _buildAnimatedBackground(),
            
            // Parallax Content
            SingleChildScrollView(
              controller: _scrollController,
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  // Glassmorphism Navbar
                  _buildGlassNavbar(),
                  
                  // Hero Section
                  _buildHeroSection(),
                  
                  const SizedBox(height: 80),
                  
                  // Quick Stats Section
                  _buildQuickStatsSection(),
                  
                  const SizedBox(height: 80),
                  
                  // Call to Action Section
                  _buildCallToActionSection(),
                  
                  const SizedBox(height: 80),
                  
                  // Footer
                  _buildFooter(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedBackground() {
    return AnimatedBuilder(
      animation: Listenable.merge([_backgroundAnimation, _particleAnimation, _gradientAnimation]),
      builder: (context, child) {
        return Stack(
          children: [
            // Dynamic Gradient Background
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Theme.of(context).colorScheme.primary.withOpacity(0.05 + _gradientAnimation.value * 0.1),
                    Theme.of(context).colorScheme.secondary.withOpacity(0.03 + _gradientAnimation.value * 0.07),
                    Theme.of(context).colorScheme.tertiary.withOpacity(0.02 + _gradientAnimation.value * 0.05),
                  ],
                ),
              ),
            ),
            
            // Enhanced Floating Particles
            ...List.generate(25, (index) {
              final size = 15.0 + (index % 4) * 12.0;
              final x = 50.0 + (index * 123.7) % MediaQuery.of(context).size.width;
              final y = 50.0 + (_particleAnimation.value * 300 + index * 67.3) % MediaQuery.of(context).size.height;
              final opacity = 0.1 + (index % 3) * 0.05;
              
              return Positioned(
                left: x,
                top: y,
                child: Container(
                  width: size,
                  height: size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Theme.of(context).colorScheme.primary.withOpacity(opacity),
                        Theme.of(context).colorScheme.primary.withOpacity(opacity * 0.5),
                        Colors.transparent,
                      ],
                    ),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.primary.withOpacity(opacity * 0.3),
                      width: 1,
                    ),
                  ),
                ).animate()
                  .scale(
                    duration: Duration(milliseconds: 2000 + index * 100),
                    begin: const Offset(0.8, 0.8),
                    end: const Offset(1.2, 1.2),
                    curve: Curves.easeInOut,
                  )
                  .fadeIn(duration: Duration(milliseconds: 1000 + index * 50)),
              );
            }),
            
            // Floating Geometric Shapes
            ...List.generate(8, (index) {
              final size = 30.0 + (index % 3) * 20.0;
              final x = 100.0 + (index * 200) % MediaQuery.of(context).size.width;
              final y = 100.0 + (_backgroundAnimation.value * 250 + index * 100) % MediaQuery.of(context).size.height;
              final rotation = _backgroundAnimation.value * 2 * pi;
              
              return Positioned(
                left: x,
                top: y,
                child: Transform.rotate(
                  angle: rotation,
                  child: Container(
                    width: size,
                    height: size,
                    decoration: BoxDecoration(
                      shape: index % 2 == 0 ? BoxShape.rectangle : BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          Theme.of(context).colorScheme.primary.withOpacity(0.05),
                          Theme.of(context).colorScheme.secondary.withOpacity(0.03),
                        ],
                      ),
                      border: Border.all(
                        color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                        width: 1,
                      ),
                    ),
                  ),
                ).animate()
                  .rotate(
                    duration: Duration(seconds: 10 + index * 2),
                    begin: 0,
                    end: 2 * pi,
                    curve: Curves.linear,
                  )
                  .fadeIn(duration: Duration(milliseconds: 1500 + index * 100)),
              );
            }),
            
            // Gradient Overlay for depth
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Theme.of(context).scaffoldBackgroundColor.withOpacity(0.9),
                    Theme.of(context).scaffoldBackgroundColor.withOpacity(0.6),
                    Theme.of(context).scaffoldBackgroundColor.withOpacity(0.9),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildGlassNavbar() {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      child: GlassCard(
        borderRadius: 20,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Portfolio',
              style: AppStyles.heading3.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.brightness_6,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.menu,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return FutureBuilder<Profile>(
      future: ProfileService.getProfileData(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          final profile = snapshot.data!;
          final screenWidth = MediaQuery.of(context).size.width;
          final isMobile = screenWidth < 768;
          final isTablet = screenWidth >= 768 && screenWidth < 1024;
          
          return Container(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 40,
              vertical: isMobile ? 20 : 40,
            ),
            child: Column(
              children: [
                SizedBox(height: isMobile ? 20 : 40),
                
                // Enhanced Profile Header with parallax effect
                Transform.translate(
                  offset: Offset(0, _scrollOffset * 0.3),
                  child: ProfileHeader(
                    profile: profile,
                    showAnimation: true,
                  ),
                ),
                
                SizedBox(height: isMobile ? 40 : 80),
                
                // Enhanced Action Buttons with glow effects
                Column(
                  children: [
                    Text(
                      'Let\'s Build Something Amazing Together',
                      style: isMobile 
                        ? AppStyles.heading3.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          )
                        : AppStyles.heading2.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                      textAlign: TextAlign.center,
                    ).animate()
                      .fadeIn(duration: 800.ms, delay: 800.ms)
                      .slideY(begin: 0.3, end: 0),
                    
                    SizedBox(height: isMobile ? 24 : 40),
                    
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: isMobile ? 16 : 24,
                      runSpacing: isMobile ? 12 : 16,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Theme.of(context).colorScheme.primary.withOpacity(0.3),
                                blurRadius: 20,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: GradientButton(
                            text: 'View Resume',
                            icon: Icons.description,
                            onPressed: () => _launchUrl(profile.resume),
                            animationDelay: const Duration(milliseconds: 1000),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.neonBlue.withOpacity(0.4),
                                blurRadius: 25,
                                spreadRadius: 3,
                              ),
                            ],
                          ),
                          child: NeonButton(
                            text: 'Contact Me',
                            icon: Icons.mail,
                            neonColor: AppColors.neonBlue,
                            onPressed: () {},
                            animationDelay: const Duration(milliseconds: 1200),
                          ),
                        ),
                      ],
                    ),
                    
                    SizedBox(height: isMobile ? 40 : 60),
                    
                    // Social Links with hover effects
                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: isMobile ? 12 : 16,
                      runSpacing: isMobile ? 8 : 12,
                      children: [
                        _buildSocialButton(
                          icon: Icons.code,
                          label: isMobile ? '' : 'GitHub',
                          url: profile.github,
                          color: AppColors.neonPurple,
                          delay: const Duration(milliseconds: 1400),
                        ),
                        _buildSocialButton(
                          icon: Icons.link,
                          label: isMobile ? '' : 'LinkedIn',
                          url: profile.linkedin,
                          color: AppColors.neonBlue,
                          delay: const Duration(milliseconds: 1500),
                        ),
                        _buildSocialButton(
                          icon: Icons.email,
                          label: isMobile ? '' : 'Email',
                          url: 'mailto:${profile.email}',
                          color: AppColors.neonGreen,
                          delay: const Duration(milliseconds: 1600),
                        ),
                      ],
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

  Widget _buildSocialButton({
    required IconData icon,
    required String label,
    required String url,
    required Color color,
    required Duration delay,
  }) {
    return Builder(
      builder: (context) {
        final screenWidth = MediaQuery.of(context).size.width;
        final isMobile = screenWidth < 768;
        
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [
                color.withOpacity(0.1),
                color.withOpacity(0.05),
              ],
            ),
            border: Border.all(
              color: color.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => _launchUrl(url),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isMobile ? 12 : 16,
                  vertical: isMobile ? 10 : 12,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      icon,
                      color: color,
                      size: isMobile ? 18 : 20,
                    ),
                    if (label.isNotEmpty) ...[
                      SizedBox(width: isMobile ? 6 : 8),
                      Flexible(
                        child: Text(
                          label,
                          style: AppStyles.bodySmall.copyWith(
                            color: color,
                            fontWeight: FontWeight.w600,
                            fontSize: isMobile ? 11 : null,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ).animate(delay: delay)
          .fadeIn(duration: 600.ms)
          .scale(
            duration: 600.ms,
            begin: const Offset(0.8, 0.8),
            end: const Offset(1.0, 1.0),
            curve: Curves.elasticOut,
          );
      }
    );
  }

  Widget _buildQuickStatsSection() {
    final stats = [
      {'label': 'Projects', 'value': '25+', 'icon': Icons.code},
      {'label': 'Certificates', 'value': '10+', 'icon': Icons.school},
      {'label': 'Skills', 'value': '15+', 'icon': Icons.psychology},
      {'label': 'Experience', 'value': '2+ yrs', 'icon': Icons.work},
    ];

    return Builder(
      builder: (context) {
        final screenWidth = MediaQuery.of(context).size.width;
        final isMobile = screenWidth < 768;
        
        return Container(
          padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 40),
          child: Column(
            children: [
              const SectionTitle(
                title: 'Quick Stats',
                subtitle: 'Numbers that tell my story',
              ),
              SizedBox(height: isMobile ? 24 : 40),
              GlassCard(
                padding: EdgeInsets.all(isMobile ? 20 : 32),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    // Calculate responsive crossAxisCount based on available width
                    int crossAxisCount = constraints.maxWidth > 600 ? 4 : 
                                       constraints.maxWidth > 400 ? 2 : 1;
                    
                    return Wrap(
                      alignment: WrapAlignment.center,
                      spacing: isMobile ? 12 : 16,
                      runSpacing: isMobile ? 12 : 16,
                      children: stats.asMap().entries.map((entry) {
                        final index = entry.key;
                        final stat = entry.value;
                        
                        // Calculate responsive card width
                        double cardWidth = (constraints.maxWidth - (16.0 * (crossAxisCount - 1))) / crossAxisCount;
                        
                        return SizedBox(
                          width: cardWidth > 0 ? cardWidth : 150,
                          child: Container(
                            padding: EdgeInsets.all(isMobile ? 8 : 12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              gradient: LinearGradient(
                                colors: [
                                  Theme.of(context).colorScheme.primary.withOpacity(0.1),
                                  Theme.of(context).colorScheme.secondary.withOpacity(0.1),
                                ],
                              ),
                              border: Border.all(
                                color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                                width: 1,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  stat['icon'] as IconData,
                                  size: isMobile ? 16 : 18,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                                SizedBox(height: isMobile ? 4 : 6),
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    stat['value'].toString(),
                                    style: AppStyles.heading3.copyWith(
                                      color: Theme.of(context).colorScheme.primary,
                                      fontWeight: FontWeight.bold,
                                      fontSize: isMobile ? 12 : 14,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                SizedBox(height: isMobile ? 2 : 4),
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    stat['label'] as String,
                                    style: AppStyles.bodySmall.copyWith(
                                      color: Theme.of(context).colorScheme.onBackground.withOpacity(0.7),
                                      fontSize: isMobile ? 8 : 9,
                                    ),
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ).animate()
                          .animate(delay: Duration(milliseconds: index * 100))
                          .fadeIn(duration: 600.ms)
                          .scale(
                            duration: 600.ms,
                            begin: const Offset(0.8, 0.8),
                            end: const Offset(1.0, 1.0),
                            curve: Curves.elasticOut,
                          );
                      }).toList(),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      }
    );
  }

  Widget _buildCallToActionSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: GlassCard(
        padding: const EdgeInsets.all(40),
        child: Column(
          children: [
            const SectionTitle(
              title: 'Let\'s Work Together',
              subtitle: 'Have a project in mind? Let\'s create something amazing!',
            ),
            const SizedBox(height: 32),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 16,
              runSpacing: 12,
              children: [
                GradientButton(
                  text: 'Hire Me',
                  icon: Icons.handshake,
                  onPressed: () {},
                  animationDelay: const Duration(milliseconds: 1400),
                ),
                NeonButton(
                  text: 'Download CV',
                  icon: Icons.download,
                  neonColor: AppColors.neonGreen,
                  onPressed: () {},
                  animationDelay: const Duration(milliseconds: 1600),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(40),
      child: Column(
        children: [
          Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Made with Flutter • Designed by Ashwin Jauhary',
            style: AppStyles.bodySmall.copyWith(
              color: Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.code,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.link,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.mail,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}
