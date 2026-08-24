import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../data/projects_data.dart';
import '../models/project.dart';
import '../widgets/project_card.dart';
import '../widgets/project_detail_sheet.dart';
import '../widgets/app_size.dart';

class AllProjectsScreen extends StatelessWidget {
  const AllProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = AppSize.isMobile;
    final projects = ProjectsData.all;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'All Projects',
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w600,
            fontSize: AppSize.sp(18),
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: AppSize.maxContentWidth),
          child: ListView(
            padding: EdgeInsets.symmetric(
              horizontal: AppSize.horizontalPadding,
              vertical: AppSize.height * 0.025,
            ),
            children: [
              Text(
                'All of my Flutter projects (${projects.length})',
                style: GoogleFonts.inter(
                  fontSize: AppSize.sp(14),
                  color: isDark
                      ? AppColors.textSecondaryDark
                      : AppColors.textSecondaryLight,
                ),
              ),
              SizedBox(height: AppSize.height * 0.025),
              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = isMobile ? 1 : 2;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: AppSize.width * 0.025,
                      mainAxisSpacing: AppSize.height * 0.025,
                      childAspectRatio: isMobile ? 0.78 : 0.85,
                    ),
                    itemCount: projects.length,
                    itemBuilder: (context, index) {
                      final project = projects[index];
                      return ProjectCard(
                        project: project,
                        isMobile: isMobile,
                        onTap: () => _openDetail(context, project),
                      );
                    },
                  );
                },
              ),
              SizedBox(height: AppSize.height * 0.05),
            ],
          ),
        ),
      ),
    );
  }

  void _openDetail(BuildContext context, Project project) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ProjectDetailSheet(project: project),
    );
  }
}
