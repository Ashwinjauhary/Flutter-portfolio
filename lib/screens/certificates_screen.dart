import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../config/app_colors.dart';
import '../config/styles.dart';
import '../config/theme.dart';
import '../data/certificates.dart';
import '../models/certificate_model.dart';
import '../widgets/section_title.dart';
import '../widgets/glass_card.dart';

class CertificatesScreen extends StatefulWidget {
  const CertificatesScreen({Key? key}) : super(key: key);

  @override
  State<CertificatesScreen> createState() => _CertificatesScreenState();
}

class _CertificatesScreenState extends State<CertificatesScreen> {
  List<Certificate> _certificates = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCertificates();
  }

  Future<void> _loadCertificates() async {
    try {
      final certificates = await CertificateService.getCertificatesData();
      setState(() {
        _certificates = certificates;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
    }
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
              _buildCertificatesGrid(),
              const SizedBox(height: 60),
              _buildStatsSection(),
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
        title: 'Certificates & Achievements',
        subtitle: 'My professional certifications and accomplishments',
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildCertificatesGrid() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_certificates.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(40),
        child: GlassCard(
          padding: const EdgeInsets.all(32),
          child: Column(
            children: [
              Icon(
                Icons.school,
                size: 64,
                color: Theme.of(context).colorScheme.onBackground.withOpacity(0.3),
              ),
              const SizedBox(height: 16),
              Text(
                'No certificates available',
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
      child: MasonryGrid(
        certificates: _certificates,
        onCertificateTap: _showCertificateDetails,
      ),
    );
  }

  Widget _buildStatsSection() {
    if (_certificates.isEmpty) return const SizedBox.shrink();
    
    final issuers = _certificates.map((c) => c.issuer).toSet();
    final skills = _certificates.expand((c) => c.skills).toSet();
    final currentYear = DateTime.now().year;
    final thisYearCertificates = _certificates.where((c) => 
        int.tryParse(c.date) == currentYear).length;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: GlassCard(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            Text(
              'Certificate Statistics',
              style: AppStyles.heading3.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        label: 'Total',
                        value: _certificates.length.toString(),
                        color: AppColors.neonBlue,
                        icon: Icons.verified,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _StatCard(
                        label: 'Issuers',
                        value: issuers.length.toString(),
                        color: AppColors.neonPurple,
                        icon: Icons.business,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        label: 'Skills',
                        value: skills.length.toString(),
                        color: AppColors.neonGreen,
                        icon: Icons.psychology,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _StatCard(
                        label: 'This Year',
                        value: thisYearCertificates.toString(),
                        color: AppColors.neonPink,
                        icon: Icons.calendar_today,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showCertificateDetails(Certificate certificate) {
    showDialog(
      context: context,
      builder: (context) => _CertificateDialog(certificate: certificate),
    );
  }
}

class MasonryGrid extends StatelessWidget {
  final List<Certificate> certificates;
  final Function(Certificate) onCertificateTap;

  const MasonryGrid({
    Key? key,
    required this.certificates,
    required this.onCertificateTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Single column layout for mobile responsiveness
        Column(
          children: certificates.asMap().entries.map((entry) {
            final index = entry.key;
            final certificate = entry.value;
            return Padding(
              padding: EdgeInsets.only(bottom: index < certificates.length - 1 ? 20 : 0),
              child: _CertificateCard(
                certificate: certificate,
                onTap: () => onCertificateTap(certificate),
                animationDelay: Duration(milliseconds: index * 100),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _CertificateCard extends StatelessWidget {
  final Certificate certificate;
  final VoidCallback onTap;
  final Duration animationDelay;

  const _CertificateCard({
    required this.certificate,
    required this.onTap,
    required this.animationDelay,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardHeight = 200.0 + (certificate.title.length % 3) * 20.0;
    
    return GestureDetector(
      onTap: onTap,
      child: GlassCard(
        padding: EdgeInsets.zero,
        borderRadius: 16,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Certificate Image
            Container(
              height: cardHeight * 0.6,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                gradient: AppTheme.primaryGradient,
              ),
              child: Stack(
                children: [
                  Center(
                    child: Icon(
                      Icons.school,
                      size: 40,
                      color: Colors.white.withOpacity(0.7),
                    ),
                  ),
                  if (certificate.image.startsWith('http'))
                    Container(
                      decoration: BoxDecoration(
                        gradient: AppTheme.primaryGradient,
                      ),
                      child: Icon(
                        Icons.school,
                        size: 40,
                        color: Colors.white.withOpacity(0.7),
                      ),
                    ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.black.withOpacity(0.7),
                      ),
                      child: Text(
                        certificate.date,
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
            // Certificate Details
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    certificate.title,
                    style: AppStyles.cardTitle.copyWith(
                      color: theme.colorScheme.onBackground,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    certificate.issuer,
                    style: AppStyles.cardSubtitle.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    certificate.description,
                    style: AppStyles.bodySmall.copyWith(
                      color: theme.colorScheme.onBackground.withOpacity(0.7),
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                  // Skills Tags
                  Wrap(
                    spacing: 4,
                    runSpacing: 4,
                    children: certificate.skills.take(3).map((skill) {
                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: theme.colorScheme.primary.withOpacity(0.1),
                          border: Border.all(
                            color: theme.colorScheme.primary.withOpacity(0.3),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          skill,
                          style: AppStyles.bodySmall.copyWith(
                            color: theme.colorScheme.primary,
                            fontSize: 9,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
        ),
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

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  final IconData icon;

  const _StatCard({
    required this.label,
    required this.value,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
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
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 24,
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: AppStyles.heading3.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            style: AppStyles.bodySmall.copyWith(
              color: Theme.of(context).colorScheme.onBackground.withOpacity(0.7),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    ).animate()
      .fadeIn(duration: 600.ms)
      .scale(
        duration: 600.ms,
        begin: const Offset(0.8, 0.8),
        end: const Offset(1.0, 1.0),
        curve: Curves.elasticOut,
      );
  }
}

class _CertificateDialog extends StatelessWidget {
  final Certificate certificate;

  const _CertificateDialog({required this.certificate});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.8,
        ),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Certificate Details',
                      style: AppStyles.heading2.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(
                      Icons.close,
                      color: theme.colorScheme.onBackground,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              
              // Certificate Image
              if (certificate.image.startsWith('http'))
                Container(
                  height: 200,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: AppTheme.primaryGradient,
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: AppTheme.primaryGradient,
                      ),
                      child: Icon(
                        Icons.school,
                        size: 60,
                        color: Colors.white.withOpacity(0.7),
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 24),
              
              // Certificate Info
              Text(
                certificate.title,
                style: AppStyles.heading2.copyWith(
                  color: theme.colorScheme.onBackground,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              
              // Issuer and Date
              Row(
                children: [
                  Icon(
                    Icons.business,
                    color: theme.colorScheme.primary,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    certificate.issuer,
                    style: AppStyles.bodyLarge.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Icon(
                    Icons.calendar_today,
                    color: theme.colorScheme.primary,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    certificate.date,
                    style: AppStyles.bodyMedium.copyWith(
                      color: theme.colorScheme.onBackground,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              
              // Description
              Text(
                'Description',
                style: AppStyles.heading3.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                certificate.description,
                style: AppStyles.bodyLarge.copyWith(
                  color: theme.colorScheme.onBackground,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 24),
              
              // Skills
              Text(
                'Skills Covered',
                style: AppStyles.heading3.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: certificate.skills.map((skill) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: theme.colorScheme.primary.withOpacity(0.1),
                      border: Border.all(
                        color: theme.colorScheme.primary.withOpacity(0.3),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      skill,
                      style: AppStyles.bodyMedium.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 32),
              
              // Action Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _launchUrl(certificate.credentialUrl),
                  icon: const Icon(Icons.link),
                  label: const Text('View Credential'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: theme.colorScheme.onPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ),
        ),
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
