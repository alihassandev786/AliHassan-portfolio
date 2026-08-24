import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../data/personal_info.dart';
import '../utils/url_helper.dart';
import 'section_title.dart';
import 'app_size.dart';

class ContactSection extends StatelessWidget {
  final bool isMobile;

  const ContactSection({super.key, required this.isMobile});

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
      color: isDark ? AppColors.darkSurface.withOpacity(0.5) : AppColors.lightBg,
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: AppSize.isMobile ? AppSize.width : 700),
          child: Column(
            children: [
              const SectionTitle(
                title: 'Get In Touch',
                subtitle: 'Feel free to reach out',
              ),
              SizedBox(height: AppSize.height * 0.04),
              Text(
                "I'm always open to discussing new projects, opportunities or just chatting about Flutter.",
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: AppSize.sp(15),
                  height: 1.6,
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
              SizedBox(height: AppSize.height * 0.04),
              Wrap(
                spacing: AppSize.width * 0.04,
                runSpacing: AppSize.height * 0.02,
                alignment: WrapAlignment.center,
                children: [
                  _ContactCard(
                    icon: Icons.email_rounded,
                    label: 'Email',
                    value: PersonalInfo.email,
                    onTap: () => UrlHelper.open('mailto:${PersonalInfo.email}'),
                    isDark: isDark,
                  ),
                  _ContactCard(
                    icon: Icons.chat_rounded,
                    label: 'WhatsApp',
                    value: 'Chat now',
                    onTap: () => UrlHelper.open('https://wa.me/${PersonalInfo.whatsapp}'),
                    isDark: isDark,
                  ),
                  _ContactCard(
                    icon: Icons.code_rounded,
                    label: 'GitHub',
                    value: 'github.com',
                    onTap: () => UrlHelper.open(PersonalInfo.github),
                    isDark: isDark,
                  ),
                  _ContactCard(
                    icon: Icons.business_center_rounded,
                    label: 'LinkedIn',
                    value: 'linkedin.com',
                    onTap: () => UrlHelper.open(PersonalInfo.linkedin),
                    isDark: isDark,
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

class _ContactCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;
  final bool isDark;

  const _ContactCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);
    final cardW = AppSize.isMobile ? AppSize.width * 0.4 : 180.0;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: cardW,
        padding: EdgeInsets.symmetric(
          vertical: AppSize.height * 0.025,
          horizontal: AppSize.width * 0.03,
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
            Container(
              width: AppSize.sp(46),
              height: AppSize.sp(46),
              decoration: BoxDecoration(
                color: AppColors.accent.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.accent, size: AppSize.sp(22)),
            ),
            SizedBox(height: AppSize.height * 0.012),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: AppSize.sp(13),
                fontWeight: FontWeight.w600,
                color: isDark
                    ? AppColors.textPrimaryDark
                    : AppColors.textPrimaryLight,
              ),
            ),
            SizedBox(height: AppSize.height * 0.005),
            Text(
              value,
              style: GoogleFonts.inter(
                fontSize: AppSize.sp(11),
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 500.ms);
  }
}
