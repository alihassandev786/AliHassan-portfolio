import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../data/personal_info.dart';
import 'section_title.dart';
import 'app_size.dart';

class AboutSection extends StatelessWidget {
  final bool isMobile;

  const AboutSection({super.key, required this.isMobile});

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
                title: 'About Me',
                subtitle: 'A short introduction',
              ),
              SizedBox(height: AppSize.height * 0.04),
              isMobile
                  ? Column(
                      children: [
                        _AboutText(isDark: isDark),
                        SizedBox(height: AppSize.height * 0.03),
                        _StatsRow(isDark: isDark, isMobile: true),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 3, child: _AboutText(isDark: isDark)),
                        SizedBox(width: AppSize.width * 0.04),
                        Expanded(
                          flex: 2,
                          child: _StatsRow(isDark: isDark, isMobile: false),
                        ),
                      ],
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AboutText extends StatelessWidget {
  final bool isDark;
  const _AboutText({required this.isDark});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);
    return Text(
      PersonalInfo.about.trim(),
      style: GoogleFonts.inter(
        fontSize: AppSize.sp(15),
        height: 1.7,
        color: isDark
            ? AppColors.textSecondaryDark
            : AppColors.textSecondaryLight,
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  final bool isDark;
  final bool isMobile;

  const _StatsRow({required this.isDark, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);
    final stats = [
      {'value': PersonalInfo.experience, 'label': 'Experience'},
      {'value': PersonalInfo.projectsCount, 'label': 'Projects'},
      {'value': 'Flutter', 'label': 'Primary Stack'},
    ];

    if (isMobile) {
      return Row(
        children: stats
            .map((s) => Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSize.width * 0.01),
                    child: _StatCard(
                      value: s['value']!,
                      label: s['label']!,
                      isDark: isDark,
                    ),
                  ),
                ))
            .toList(),
      );
    }

    return Column(
      children: stats
          .map((s) => Padding(
                padding: EdgeInsets.only(bottom: AppSize.height * 0.018),
                child: _StatCard(
                  value: s['value']!,
                  label: s['label']!,
                  isDark: isDark,
                ),
              ))
          .toList(),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final bool isDark;

  const _StatCard({
    required this.value,
    required this.label,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: AppSize.height * 0.022,
        horizontal: AppSize.width * 0.04,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: AppSize.sp(17),
              fontWeight: FontWeight.w700,
              color: AppColors.accent,
            ),
          ),
          SizedBox(height: AppSize.height * 0.005),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: AppSize.sp(12),
              color: isDark
                  ? AppColors.textSecondaryDark
                  : AppColors.textSecondaryLight,
            ),
          ),
        ],
      ),
    );
  }
}
