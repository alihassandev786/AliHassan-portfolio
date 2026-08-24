import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../data/personal_info.dart';
import '../utils/url_helper.dart';
import 'app_size.dart';

class AppFooter extends StatelessWidget {
  final bool isMobile;

  const AppFooter({super.key, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: AppSize.horizontalPadding,
        vertical: AppSize.height * 0.045,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkBg : AppColors.lightSurface,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          ),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: AppSize.maxContentWidth),
          child: Column(
            children: [
              Text(
                PersonalInfo.name,
                style: GoogleFonts.inter(
                  fontSize: AppSize.sp(17),
                  fontWeight: FontWeight.w700,
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
              SizedBox(height: AppSize.height * 0.005),
              Text(
                PersonalInfo.role,
                style: GoogleFonts.inter(
                  fontSize: AppSize.sp(13),
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
              SizedBox(height: AppSize.height * 0.02),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () => UrlHelper.open(PersonalInfo.github),
                    icon: Icon(Icons.code_rounded, size: AppSize.sp(22)),
                    tooltip: 'GitHub',
                    color: AppColors.accent,
                  ),
                  IconButton(
                    onPressed: () => UrlHelper.open('https://wa.me/${PersonalInfo.whatsapp}'),
                    icon: Icon(Icons.chat_rounded, size: AppSize.sp(22)),
                    tooltip: 'WhatsApp',
                    color: AppColors.accent,
                  ),
                  IconButton(
                    onPressed: () => UrlHelper.open(PersonalInfo.linkedin),
                    icon: Icon(Icons.business_center_rounded, size: AppSize.sp(22)),
                    tooltip: 'LinkedIn',
                    color: AppColors.accent,
                  ),
                  IconButton(
                    onPressed: () =>
                        UrlHelper.open('mailto:${PersonalInfo.email}'),
                    icon: Icon(Icons.email_rounded, size: AppSize.sp(22)),
                    tooltip: 'Email',
                    color: AppColors.accent,
                  ),
                ],
              ),
              SizedBox(height: AppSize.height * 0.012),
              Text(
                '© 2026 ${PersonalInfo.name}. All rights reserved.',
                style: GoogleFonts.inter(
                  fontSize: AppSize.sp(12),
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
              SizedBox(height: AppSize.height * 0.02),
            ],
          ),
        ),
      ),
    );
  }
}
