import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import 'section_title.dart';
import 'app_size.dart';

class SkillsSection extends StatelessWidget {
  final bool isMobile;

  const SkillsSection({super.key, required this.isMobile});

  static const _groups = [
    {
      'title': 'Mobile Development',
      'skills': ['Flutter', 'Dart', 'Provider', 'GetX', 'Firebase'],
    },
    {
      'title': 'Backend & APIs',
      'skills': ['REST APIs', 'Firebase Auth', 'Firestore', 'HTTP', "Supabase", "Google Maps Integration","Location & GPS Services","Push Notifications","In-App Purchases"],
    },
    {
      'title': 'UI / UX',
      'skills': ['Material 3', 'Responsive UI', 'Animations', 'Custom Widgets'],
    },
    {
      'title': 'Tools',
      'skills': ['Git', 'Android Studio', 'Postman'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppSize.horizontalPadding,
        vertical: AppSize.sectionVPadding,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: AppSize.maxContentWidth),
          child: Column(
            children: [
              const SectionTitle(
                title: 'Skills',
                subtitle: 'Technologies I work with',
              ),
              SizedBox(height: AppSize.height * 0.04),
              Wrap(
                spacing: AppSize.width * 0.03,
                runSpacing: AppSize.height * 0.02,
                children: _groups
                    .map((g) => SizedBox(
                          width: isMobile
                              ? double.infinity
                              : (AppSize.maxContentWidth - AppSize.width * 0.06) / 2,
                          child: _SkillGroupCard(
                            title: g['title'] as String,
                            skills: g['skills'] as List<String>,
                            isDark: isDark,
                          ),
                        ))
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SkillGroupCard extends StatelessWidget {
  final String title;
  final List<String> skills;
  final bool isDark;

  const _SkillGroupCard({
    required this.title,
    required this.skills,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);
    return Container(
      padding: EdgeInsets.all(AppSize.width * 0.04),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: AppSize.sp(16),
              fontWeight: FontWeight.w700,
              color: isDark
                  ? AppColors.textPrimaryDark
                  : AppColors.textPrimaryLight,
            ),
          ),
          SizedBox(height: AppSize.height * 0.015),
          Wrap(
            spacing: AppSize.width * 0.02,
            runSpacing: AppSize.height * 0.01,
            children: skills
                .map((s) => Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSize.width * 0.03,
                        vertical: AppSize.height * 0.007,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        s,
                        style: GoogleFonts.inter(
                          fontSize: AppSize.sp(12),
                          fontWeight: FontWeight.w500,
                          color: AppColors.accent,
                        ),
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }
}
