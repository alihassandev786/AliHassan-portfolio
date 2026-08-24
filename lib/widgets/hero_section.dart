import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/app_theme.dart';
import '../data/personal_info.dart';
import '../utils/url_helper.dart';
import 'app_size.dart';

class HeroSection extends StatelessWidget {
  final bool isMobile;
  final VoidCallback onViewProjects;

  const HeroSection({
    super.key,
    required this.isMobile,
    required this.onViewProjects,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppSize.horizontalPadding,
        vertical: isMobile ? AppSize.height * 0.05 : AppSize.height * 0.09,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: AppSize.maxContentWidth),
          child: isMobile
              ? Column(
                  children: [
                    _ProfileImage(
                      isDark: isDark,
                      size: AppSize.width * 0.42,
                    ),
                    SizedBox(height: AppSize.height * 0.04),
                    _TextContent(
                      isDark: isDark,
                      isMobile: true,
                      onViewProjects: onViewProjects,
                    ),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 3,
                      child: _TextContent(
                        isDark: isDark,
                        isMobile: false,
                        onViewProjects: onViewProjects,
                      ),
                    ),
                    SizedBox(width: AppSize.width * 0.04),
                    Expanded(
                      flex: 2,
                      child: _ProfileImage(
                        isDark: isDark,
                        size: AppSize.width * 0.18,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _TextContent extends StatelessWidget {
  final bool isDark;
  final bool isMobile;
  final VoidCallback onViewProjects;

  const _TextContent({
    required this.isDark,
    required this.isMobile,
    required this.onViewProjects,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);
    return Column(
      crossAxisAlignment:
          isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          "Hi, I'm ${PersonalInfo.name}",
          style: GoogleFonts.inter(
            fontSize: AppSize.sp(isMobile ? 17 : 20),
            fontWeight: FontWeight.w500,
            color: AppColors.accent,
          ),
        ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.2, end: 0),
        SizedBox(height: AppSize.height * 0.01),
        Text(
          PersonalInfo.role,
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: GoogleFonts.inter(
            fontSize: AppSize.sp(isMobile ? 32 : 46),
            fontWeight: FontWeight.w800,
            height: 1.15,
            letterSpacing: -1,
            color:
                isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight,
          ),
        )
            .animate()
            .fadeIn(delay: 100.ms, duration: 500.ms)
            .slideY(begin: 0.2, end: 0),
        SizedBox(height: AppSize.height * 0.018),
        Text(
          PersonalInfo.tagline,
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: GoogleFonts.inter(
            fontSize: AppSize.sp(isMobile ? 14 : 16),
            height: 1.6,
            color: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
          ),
        ).animate().fadeIn(delay: 200.ms, duration: 500.ms),
        SizedBox(height: AppSize.height * 0.012),
        Text(
          "I'm a Flutter Developer with ${PersonalInfo.experience} of practical experience, focused on building modern mobile applications and continuously improving my skills through real-world projects (${PersonalInfo.projectsCount} completed).",
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: GoogleFonts.inter(
            fontSize: AppSize.sp(isMobile ? 13 : 15),
            height: 1.6,
            color: isDark
                ? AppColors.textSecondaryDark
                : AppColors.textSecondaryLight,
          ),
        ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
        SizedBox(height: AppSize.height * 0.035),
        Wrap(
          spacing: AppSize.width * 0.03,
          runSpacing: AppSize.height * 0.012,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            ElevatedButton.icon(
              onPressed: onViewProjects,
              icon: Icon(Icons.folder_open_rounded, size: AppSize.sp(17)),
              label: const Text('View My Projects'),
            ),
            OutlinedButton.icon(
              onPressed: () => UrlHelper.downloadCv(PersonalInfo.cvAssetPath),
              icon: Icon(Icons.download_rounded, size: AppSize.sp(17)),
              label: const Text('Download CV'),
            ),
          ],
        ).animate().fadeIn(delay: 400.ms, duration: 500.ms),
        SizedBox(height: AppSize.height * 0.03),
        Wrap(
          spacing: AppSize.width * 0.02,
          runSpacing: AppSize.height * 0.01,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            _TechBadge(label: 'Flutter', isDark: isDark),
            _TechBadge(label: 'Dart', isDark: isDark),
            _TechBadge(label: 'Firebase', isDark: isDark),
            _TechBadge(label: 'REST APIs', isDark: isDark),
            _TechBadge(label: 'Supabase', isDark: isDark),
            _TechBadge(label: 'Map Integration', isDark: isDark),


          ],
        ).animate().fadeIn(delay: 500.ms, duration: 500.ms),
      ],
    );
  }
}

class _TechBadge extends StatelessWidget {
  final String label;
  final bool isDark;

  const _TechBadge({required this.label, required this.isDark});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSize.width * 0.03,
        vertical: AppSize.height * 0.007,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
        ),
      ),
      child: Text(
        label,
        style: GoogleFonts.inter(
          fontSize: AppSize.sp(12),
          fontWeight: FontWeight.w500,
          color: isDark
              ? AppColors.textSecondaryDark
              : AppColors.textSecondaryLight,
        ),
      ),
    );
  }
}

class _ProfileImage extends StatelessWidget {
  final bool isDark;
  final double size;

  const _ProfileImage({required this.isDark, required this.size});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: size + 40,
            height: size + 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.accent.withOpacity(0.25),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          Container(
            width: size + 12,
            height: size + 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.accent.withOpacity(0.4),
                width: 2,
              ),
            ),
          ),
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.accent.withOpacity(0.3),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                PersonalInfo.profileImage,
                fit: BoxFit.cover,
                width: size,
                height: size,
                errorBuilder: (_, __, ___) => Container(
                  color: AppColors.accent,
                  child: Center(
                    child: Text(
                      'AH',
                      style: GoogleFonts.inter(
                        fontSize: size * 0.32,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 700.ms).scale(begin: const Offset(0.9, 0.9));
  }
}
