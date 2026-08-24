import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../models/project.dart';
import '../utils/url_helper.dart';
import 'app_size.dart';

class ProjectCard extends StatefulWidget {
  final Project project;
  final bool isMobile;
  final VoidCallback? onTap;

  const ProjectCard({
    super.key,
    required this.project,
    required this.isMobile,
    this.onTap,
  });

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final p = widget.project;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.identity()
          ..translate(0.0, _hovered ? -4.0 : 0.0),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hovered
                ? AppColors.accent.withOpacity(0.5)
                : (isDark ? AppColors.darkBorder : AppColors.lightBorder),
          ),
          boxShadow: _hovered
              ? [
                  BoxShadow(
                    color: AppColors.accent.withOpacity(0.15),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ]
              : [],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(15),
                  ),
                  child: AspectRatio(
                    aspectRatio: 16 / 10,
                    child: Image.asset(
                      p.imageAsset,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: isDark
                              ? AppColors.darkSurface
                              : const Color(0xFFF1F5F9),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.phone_android_rounded,
                                  size: AppSize.sp(38),
                                  color: AppColors.accent.withOpacity(0.6),
                                ),
                                SizedBox(height: AppSize.height * 0.01),
                                Text(
                                  p.title,
                                  style: GoogleFonts.inter(
                                    fontSize: AppSize.sp(13),
                                    color: isDark
                                        ? AppColors.textSecondaryDark
                                        : AppColors.textSecondaryLight,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: AppSize.height * 0.018,
                    horizontal: AppSize.width * 0.03,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.title,
                        style: GoogleFonts.inter(
                          fontSize: AppSize.sp(17),
                          fontWeight: FontWeight.w700,
                          color: isDark
                              ? AppColors.textPrimaryDark
                              : AppColors.textPrimaryLight,
                        ),
                      ),
                      SizedBox(height: AppSize.height * 0.01),
                      Text(
                        p.shortDescription,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inter(
                          fontSize: AppSize.sp(13),
                          height: 1.5,
                          color: isDark
                              ? AppColors.textSecondaryDark
                              : AppColors.textSecondaryLight,
                        ),
                      ),
                      SizedBox(height: AppSize.height * 0.015),
                      Wrap(
                        spacing: AppSize.width * 0.015,
                        runSpacing: AppSize.height * 0.008,
                        children: [
                          // Pehle 3 technologies
                          ...p.technologies.take(3).map(
                                (t) => Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: AppSize.width * 0.025,
                                vertical: AppSize.height * 0.005,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.accent.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                t,
                                style: GoogleFonts.inter(
                                  fontSize: AppSize.sp(11),
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.accent,
                                ),
                              ),
                            ),
                          ),
                          // Agar 3 se zyada hain to "+ more" dikhao
                          if (p.technologies.length > 3)
                            Text(
                              '+ more...',
                              style: GoogleFonts.inter(
                                fontSize: AppSize.sp(16),
                                fontWeight: FontWeight.w500,
                                color: AppColors.accent,
                              ),
                            ),
                        ],
                      ),                      SizedBox(height: AppSize.height * 0.018),
                      Wrap(
                        spacing: AppSize.width * 0.02,
                        runSpacing: AppSize.height * 0.01,
                        children: [
                          if (p.githubUrl != null)
                            _ActionChip(
                              icon: Icons.code_rounded,
                              label: 'GitHub',
                              onTap: () => UrlHelper.open(p.githubUrl),
                              isDark: isDark,
                            ),
                          if (p.playStoreUrl != null)
                            _ActionChip(
                              icon: Icons.shop_rounded,
                              label: 'Download App',
                              onTap: () => UrlHelper.open(p.playStoreUrl),
                              isDark: isDark,
                            )
                          else if (p.apkUrl != null)
                            _ActionChip(
                              icon: Icons.android_rounded,
                              label: 'Download App',
                              onTap: () => UrlHelper.open(p.apkUrl),
                              isDark: isDark,
                            ),
                          if (p.liveDemoUrl != null)
                            _ActionChip(
                              icon: Icons.open_in_new_rounded,
                              label: 'Live Demo',
                              onTap: () => UrlHelper.open(p.liveDemoUrl),
                              isDark: isDark,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ActionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDark;

  const _ActionChip({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSize.width * 0.025,
          vertical: AppSize.height * 0.007,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: AppSize.sp(13), color: AppColors.accent),
            SizedBox(width: AppSize.width * 0.01),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: AppSize.sp(11),
                fontWeight: FontWeight.w500,
                color: isDark
                    ? AppColors.textSecondaryDark
                    : AppColors.textSecondaryLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
