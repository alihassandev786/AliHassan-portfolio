import 'package:flutter/material.dart';
import '../widgets/app_header.dart';
import '../widgets/hero_section.dart';
import '../widgets/about_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/projects_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/footer.dart';
import '../widgets/app_size.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final bool isDark;

  const HomeScreen({
    super.key,
    required this.onToggleTheme,
    required this.isDark,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();
  bool _isScrolled = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final scrolled = _scrollController.offset > 40;
      if (scrolled != _isScrolled) {
        setState(() => _isScrolled = scrolled);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOutCubic,
        alignment: 0.1,
      );
    }
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);
    final isMobile = AppSize.isMobile;

    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                SizedBox(height: isMobile ? AppSize.height * 0.09 : AppSize.height * 0.1),
                HeroSection(
                  isMobile: isMobile,
                  onViewProjects: () => _scrollTo(_projectsKey),
                ),
                Container(key: _aboutKey, child: AboutSection(isMobile: isMobile)),
                Container(key: _skillsKey, child: SkillsSection(isMobile: isMobile)),
                Container(key: _projectsKey, child: ProjectsSection(isMobile: isMobile)),
                Container(key: _contactKey, child: ContactSection(isMobile: isMobile)),
                AppFooter(isMobile: isMobile),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: AppHeader(
              isDark: widget.isDark,
              onToggleTheme: widget.onToggleTheme,
              onHome: _scrollToTop,
              onAbout: () => _scrollTo(_aboutKey),
              onSkills: () => _scrollTo(_skillsKey),
              onProjects: () => _scrollTo(_projectsKey),
              onContact: () => _scrollTo(_contactKey),
              isMobile: isMobile,
              isScrolled: _isScrolled,
            ),
          ),
        ],
      ),
    );
  }
}
