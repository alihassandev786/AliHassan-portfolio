import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../data/personal_info.dart';
import '../utils/url_helper.dart';
import 'app_size.dart';

class AppHeader extends StatelessWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;
  final VoidCallback onHome;
  final VoidCallback onAbout;
  final VoidCallback onSkills;
  final VoidCallback onProjects;
  final VoidCallback onContact;
  final bool isMobile;
  final bool isScrolled;

  const AppHeader({
    super.key,
    required this.isDark,
    required this.onToggleTheme,
    required this.onHome,
    required this.onAbout,
    required this.onSkills,
    required this.onProjects,
    required this.onContact,
    required this.isMobile,
    this.isScrolled = false,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);
    final bg = isDark
        ? (isScrolled ? AppColors.darkSurface.withOpacity(0.95) : Colors.transparent)
        : (isScrolled ? AppColors.lightSurface.withOpacity(0.95) : Colors.transparent);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? AppSize.width * 0.04 : AppSize.width * 0.04,
        vertical: AppSize.height * 0.012,
      ),
      decoration: BoxDecoration(
        color: bg,
        border: isScrolled
            ? Border(
                bottom: BorderSide(
                  color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
                  width: 1,
                ),
              )
            : null,
      ),
      child: SafeArea(
        bottom: false,
        child: Row(
          children: [
            GestureDetector(
              onTap: onHome,
              child: Row(
                children: [
                  Container(
                    width: AppSize.sp(34),
                    height: AppSize.sp(34),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: const LinearGradient(
                        colors: [AppColors.gradientStart, AppColors.gradientEnd],
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'AH',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: AppSize.sp(13),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: AppSize.width * 0.03),
                  if (!isMobile)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          PersonalInfo.name,
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.w700,
                            fontSize: AppSize.sp(15),
                            color: isDark
                                ? AppColors.textPrimaryDark
                                : AppColors.textPrimaryLight,
                          ),
                        ),
                        Text(
                          PersonalInfo.role,
                          style: GoogleFonts.inter(
                            fontSize: AppSize.sp(11),
                            color: isDark
                                ? AppColors.textSecondaryDark
                                : AppColors.textSecondaryLight,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
            const Spacer(),
            if (!isMobile) ...[
              _NavItem(label: 'Home', onTap: onHome, isDark: isDark),
              _NavItem(label: 'About', onTap: onAbout, isDark: isDark),
              _NavItem(label: 'Skills', onTap: onSkills, isDark: isDark),
              _NavItem(label: 'Projects', onTap: onProjects, isDark: isDark),
              _NavItem(label: 'Contact', onTap: onContact, isDark: isDark),
              SizedBox(width: AppSize.width * 0.015),
              OutlinedButton.icon(
                onPressed: () => UrlHelper.open(PersonalInfo.cvOnlineUrl),
                icon: Icon(Icons.download_rounded, size: AppSize.sp(16)),
                label: const Text('Download CV'),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSize.width * 0.015,
                    vertical: AppSize.height * 0.01,
                  ),
                ),
              ),
              SizedBox(width: AppSize.width * 0.01),
            ],
            IconButton(
              onPressed: onToggleTheme,
              tooltip: isDark ? 'Light mode' : 'Dark mode',
              icon: Icon(
                isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                color: isDark ? AppColors.accent : AppColors.accentDark,
                size: AppSize.sp(22),
              ),
            ),
            if (isMobile)
              IconButton(
                onPressed: () => _showMobileMenu(context),
                icon: Icon(
                  Icons.menu_rounded,
                  size: AppSize.sp(24),
                  color: isDark
                      ? AppColors.textPrimaryDark
                      : AppColors.textPrimaryLight,
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _showMobileMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppColors.darkCard : AppColors.lightCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        AppSize.init(ctx);
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: AppSize.height * 0.025,
              horizontal: AppSize.width * 0.04,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _MobileNavItem(label: 'Home', onTap: () { Navigator.pop(ctx); onHome(); }),
                _MobileNavItem(label: 'About', onTap: () { Navigator.pop(ctx); onAbout(); }),
                _MobileNavItem(label: 'Skills', onTap: () { Navigator.pop(ctx); onSkills(); }),
                _MobileNavItem(label: 'Projects', onTap: () { Navigator.pop(ctx); onProjects(); }),
                _MobileNavItem(label: 'Contact', onTap: () { Navigator.pop(ctx); onContact(); }),
                SizedBox(height: AppSize.height * 0.015),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(ctx);
                      UrlHelper.open(PersonalInfo.cvOnlineUrl);
                    },
                    icon: Icon(Icons.download_rounded, size: AppSize.sp(17)),
                    label: const Text('Download CV'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _NavItem extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final bool isDark;

  const _NavItem({
    required this.label,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSize.width * 0.008),
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          foregroundColor: isDark
              ? AppColors.textSecondaryDark
              : AppColors.textSecondaryLight,
          padding: EdgeInsets.symmetric(
            horizontal: AppSize.width * 0.012,
            vertical: AppSize.height * 0.008,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w500,
            fontSize: AppSize.sp(13),
          ),
        ),
      ),
    );
  }
}

class _MobileNavItem extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _MobileNavItem({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);
    return ListTile(
      title: Text(
        label,
        style: GoogleFonts.inter(
          fontWeight: FontWeight.w500,
          fontSize: AppSize.sp(15),
        ),
      ),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}
