import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/localization/extention.dart';
import 'package:task_manager/core/routing/route_names.dart';
import 'package:task_manager/core/shared/widgets/custom_refresh_widget.dart';
import 'package:task_manager/core/theme/app_typography.dart';
import 'package:task_manager/core/theme/extensions/app_theme_extension.dart';
import 'package:task_manager/core/theme/palette/app_palette.dart';
import 'package:task_manager/features/home/domain/entities/projects_model/users_entity.dart';
import 'package:task_manager/features/home/presentation/blocs/projects/projects_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<ProjectsBloc>().add(GetProjectsEvent());
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? Colors.grey[900] : AppPalette.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: isDarkMode ? Colors.grey[900] : AppPalette.white,
        elevation: 0,
        title: Text(
          context.l10n.projects,
          style: context.textStyles.text3XlBold.copyWith(
            fontSize: 22.sp,
            color: isDarkMode ? AppPalette.white : context.colors.bgPrimary.normal.focused,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.refresh_rounded,
              color: isDarkMode ? AppPalette.white : context.colors.bgPrimary.normal.focused,
              size: 24.r,
            ),
            onPressed: () {
              context.read<ProjectsBloc>().add(GetProjectsEvent());
            },
          ),
        ],
      ),
      body: BlocConsumer<ProjectsBloc, ProjectsState>(
        listener: (context, state) {
          if (state is ProjectsFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: context.colors.bgPrimary.normal.focused,
              ),
            );
          }
        },
        builder: (context, state) {
          return switch (state) {
            ProjectsInitial() || ProjectsLoading() => _buildLoadingShimmer(),
            final ProjectsFailure state => _buildErrorWidget(state.message),
            final ProjectsLoaded state => _buildProjectsList(state),
          };
        },
      ),
    );
  }

  Widget _buildProjectsList(ProjectsLoaded state) {
    final projectsList = state.projects.users ?? [];

    if (projectsList.isEmpty) {
      return Center(
        child: Text(
          context.l10n.no_projects_found,
          style: context.textStyles.titleMedium?.copyWith(
            color: context.colors.bgPrimary.normal.focused,
            fontSize: 16.sp,
          ),
        ),
      );
    }

    return CustomRefreshWidget(
      onRefresh: () async =>
          context.read<ProjectsBloc>().add(GetProjectsEvent()),
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        itemCount: projectsList.length,
        separatorBuilder: (context, index) => SizedBox(height: 12.h),
        itemBuilder: (context, index) {
          final project = projectsList[index];
          final String fullName = '${project.firstName} ${project.lastName}';

          return ProjectCard(project: project, fullName: fullName);
        },
      ),
    );
  }

  Widget _buildLoadingShimmer() {
    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      itemCount: 5,
      separatorBuilder: (context, index) => SizedBox(height: 12.h),
      itemBuilder: (context, index) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          height: 95.h,
          decoration: BoxDecoration(
            color: context.colors.bgPrimary.normal.focused.withAlpha(10),
            borderRadius: BorderRadius.circular(16.r),
          ),
        );
      },
    );
  }

  Widget _buildErrorWidget(String message) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 60.r,
              color: context.colors.bgPrimary.normal.focused,
            ),
            SizedBox(height: 16.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: context.textStyles.titleMedium?.copyWith(
                fontSize: 14.sp,
                color: context.colors.bgPrimary.normal.focused,
              ),
            ),
            SizedBox(height: 16.h),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: context.colors.bgPrimary.normal.defaultColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
              onPressed: () {
                context.read<ProjectsBloc>().add(GetProjectsEvent());
              },
              child: Text(
                context.l10n.retry,
                style: TextStyle(fontSize: 14.sp, color: AppPalette.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  const ProjectCard({super.key, required this.project, required this.fullName});

  final UsersEntity project;
  final String fullName;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: () {
        context.pushNamed(
          RouteNames.projectDetails,
          extra: {'project': project},
        );
      },
      child: Container(
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: isDarkMode ? Colors.grey[850] : AppPalette.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: isDarkMode ? Colors.transparent : context.colors.bgPrimary.normal.focused.withAlpha(20),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(10),
              blurRadius: 10.r,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'avatar_${project.id}',
              child: CircleAvatar(
                radius: 28.r,
                backgroundColor: context.colors.bgPrimary.normal.defaultColor
                    .withAlpha(30),
                backgroundImage: project.image != '...'
                    ? NetworkImage(project.image ?? '')
                    : null,
                child: project.image == '...'
                    ? Icon(
                        Icons.work_outline_rounded,
                        color: context.colors.bgPrimary.normal.defaultColor,
                        size: 24.r,
                      )
                    : null,
              ),
            ),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          fullName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.textStyles.text3XlBold.copyWith(
                            fontSize: 16.sp,
                            color: isDarkMode ? AppPalette.white : context.colors.bgPrimary.normal.focused,
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 4.h,
                        ),
                        decoration: BoxDecoration(
                          color: isDarkMode
                              ? context.colors.bgPrimary.normal.defaultColor.withAlpha(40)
                              : context.colors.bgPrimary.normal.focused.withAlpha(30),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        child: Text(
                          project.role ?? '',
                          style: context.textStyles.titleMedium?.copyWith(
                            color: isDarkMode ? AppPalette.white : context.colors.bgPrimary.normal.focused,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    project.company?.name ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textStyles.titleMedium?.copyWith(
                      color: isDarkMode
                          ? Colors.grey[400]
                          : context.colors.bgPrimary.normal.focused.withAlpha(150),
                      fontSize: 13.sp,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Icon(
                        Icons.domain_rounded,
                        size: 14.r,
                        color: isDarkMode ? Colors.grey[400] : context.colors.bgPrimary.normal.focused.withAlpha(120),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        project.company?.department ?? '',
                        style: context.textStyles.titleMedium?.copyWith(
                          fontSize: 12.sp,
                          color: isDarkMode ? Colors.grey[400] : context.colors.bgPrimary.normal.focused.withAlpha(150),
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        Icons.email_outlined,
                        size: 14.r,
                        color: isDarkMode ? Colors.grey[400] : context.colors.bgPrimary.normal.focused.withAlpha(120),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        context.l10n.contact,
                        style: context.textStyles.titleMedium?.copyWith(
                          fontSize: 12.sp,
                          color: context.colors.bgPrimary.normal.defaultColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
