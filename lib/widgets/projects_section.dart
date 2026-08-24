import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../data/projects_data.dart';
import '../models/project.dart';
import 'section_title.dart';
import 'project_card.dart';
import '../screens/all_projects_screen.dart';
import 'project_detail_sheet.dart';
import 'app_size.dart';

class ProjectsSection extends StatelessWidget {
  final bool isMobile;

  const ProjectsSection({super.key, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    AppSize.init(context);
    final featured = ProjectsData.featured;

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
                title: 'Featured Projects',
                subtitle: 'Some of the apps I have built',
              ),
              SizedBox(height: AppSize.height * 0.035),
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
                    itemCount: featured.length,
                    itemBuilder: (context, index) {
                      final project = featured[index];
                      return ProjectCard(
                        project: project,
                        isMobile: isMobile,
                        onTap: () => _openDetail(context, project),
                      );
                    },
                  );
                },
              ),
              SizedBox(height: AppSize.height * 0.04),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const AllProjectsScreen(),
                    ),
                  );
                },
                icon: Icon(Icons.apps_rounded, size: AppSize.sp(17)),
                label: const Text('View All Projects'),
              ),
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
