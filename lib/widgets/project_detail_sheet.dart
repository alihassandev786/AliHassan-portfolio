import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../models/project.dart';
import '../utils/url_helper.dart';
import 'app_size.dart';

class ProjectDetailSheet extends StatelessWidget {
  final Project project;

  const ProjectDetailSheet({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final p = project;

    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: ListView(
            controller: scrollController,
            padding: EdgeInsets.fromLTRB(
              AppSize.horizontalPadding,
              AppSize.height * 0.015,
              AppSize.horizontalPadding,
              AppSize.height * 0.05,
            ),
            children: [
              Center(
                child: Container(
                  width: AppSize.width * 0.1,
                  height: 4,
                  margin: EdgeInsets.only(bottom: AppSize.height * 0.025),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Text(
                p.title,
                style: GoogleFonts.inter(
                  fontSize: AppSize.sp(22),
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
                children: p.technologies
                    .map((t) => Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: AppSize.width * 0.03,
                            vertical: AppSize.height * 0.007,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.accent.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            t,
                            style: GoogleFonts.inter(
                              fontSize: AppSize.sp(12),
                              fontWeight: FontWeight.w500,
                              color: AppColors.accent,
                            ),
                          ),
                        ))
                    .toList(),
              ),
              SizedBox(height: AppSize.height * 0.03),
              Text(
                'Overview',
                style: GoogleFonts.inter(
                  fontSize: AppSize.sp(15),
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              SizedBox(height: AppSize.height * 0.01),
              Text(
                p.fullDescription,
                style: GoogleFonts.inter(
                  fontSize: AppSize.sp(14),
                  height: 1.6,
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
              SizedBox(height: AppSize.height * 0.03),
              Text(
                'Main Features',
                style: GoogleFonts.inter(
                  fontSize: AppSize.sp(15),
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              SizedBox(height: AppSize.height * 0.015),
              ...p.features.map(
                (f) => Padding(
                  padding: EdgeInsets.only(bottom: AppSize.height * 0.01),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.check_circle_rounded,
                          size: AppSize.sp(17), color: AppColors.accent),
                      SizedBox(width: AppSize.width * 0.025),
                      Expanded(
                        child: Text(
                          f,
                          style: GoogleFonts.inter(
                            fontSize: AppSize.sp(13),
                            color: isDark
                                ? AppColors.textSecondaryDark
                                : AppColors.textSecondaryLight,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: AppSize.height * 0.035),
              Wrap(
                spacing: AppSize.width * 0.03,
                runSpacing: AppSize.height * 0.015,
                children: [
                  if (p.githubUrl != null)
                    ElevatedButton.icon(
                      onPressed: () => UrlHelper.open(p.githubUrl),
                      icon: Icon(Icons.code_rounded, size: AppSize.sp(17)),
                      label: const Text('GitHub'),
                    ),
                  if (p.playStoreUrl != null)
                    OutlinedButton.icon(
                      onPressed: () => UrlHelper.open(p.playStoreUrl),
                      icon: Icon(Icons.shop_rounded, size: AppSize.sp(17)),
                      label: const Text('Download App'),
                    )
                  else if (p.apkUrl != null)
                    OutlinedButton.icon(
                      onPressed: () => UrlHelper.open(p.apkUrl),
                      icon: Icon(Icons.android_rounded, size: AppSize.sp(17)),
                      label: const Text('Download App'),
                    ),
                  if (p.liveDemoUrl != null)
                    OutlinedButton.icon(
                      onPressed: () => UrlHelper.open(p.liveDemoUrl),
                      icon: Icon(Icons.open_in_new_rounded, size: AppSize.sp(17)),
                      label: const Text('Live Demo'),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
