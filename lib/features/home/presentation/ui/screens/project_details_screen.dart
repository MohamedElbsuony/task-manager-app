import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task_manager/core/localization/extention.dart';
import 'package:task_manager/core/theme/app_typography.dart';
import 'package:task_manager/core/theme/extensions/app_theme_extension.dart';
import 'package:task_manager/core/theme/palette/app_palette.dart';
import 'package:task_manager/features/home/domain/entities/projects_model/users_entity.dart';
import 'package:task_manager/features/home/domain/inputs/add_task_inputs.dart';
import 'package:task_manager/features/home/domain/inputs/update_task_inputs.dart';
import 'package:task_manager/features/home/presentation/blocs/bloc/tasks_bloc_bloc.dart';

class ProjectDetailsScreen extends StatefulWidget {
  final UsersEntity projectData;

  const ProjectDetailsScreen({super.key, required this.projectData});

  @override
  State<ProjectDetailsScreen> createState() => _ProjectDetailsScreenState();
}

class _ProjectDetailsScreenState extends State<ProjectDetailsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<TasksBlocBloc>().add(
      GetTasksByProjectIdEvent(projectId: widget.projectData.id ?? 0),
    );
  }

  void _showAddTaskDialog(bool isDarkMode) {
    final TextEditingController controller = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Container(
            decoration: BoxDecoration(
              color: isDarkMode ? Colors.grey[850] : AppPalette.white,
              borderRadius: BorderRadius.circular(20.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(15),
                  blurRadius: 20.r,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            padding: EdgeInsets.all(24.w),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8.r),
                        decoration: BoxDecoration(
                          color: context.colors.bgPrimary.normal.defaultColor
                              .withAlpha(20),
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Icon(
                          Icons.add_task_rounded,
                          color: context.colors.bgPrimary.normal.defaultColor,
                          size: 20.r,
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Text(
                          context.l10n.add_task,
                          style: context.textStyles.text3XlBold
                              .copyWith(
                            fontSize: 18.sp,
                            color: isDarkMode ? AppPalette.white : context.colors.bgPrimary.normal.focused,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.pop(dialogContext),
                        child: Icon(
                          Icons.close_rounded,
                          color: isDarkMode ? Colors.grey[400] : context.colors.bgPrimary.normal.focused.withAlpha(120),
                          size: 20.r,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.h),
                  // Text field
                  TextFormField(
                    controller: controller,
                    autofocus: true,
                    maxLines: 3,
                    minLines: 1,
                    textCapitalization: TextCapitalization.sentences,
                    style: context.textStyles.titleMedium?.copyWith(
                      fontSize: 14.sp,
                      color: isDarkMode ? AppPalette.white : context.colors.bgPrimary.normal.focused,
                    ),
                    decoration: InputDecoration(
                      hintText: context.l10n.task_hint,
                      hintStyle: context.textStyles.titleMedium?.copyWith(
                        fontSize: 14.sp,
                        color: isDarkMode ? Colors.grey[500] : context.colors.bgPrimary.normal.focused.withAlpha(80),
                      ),
                      filled: true,
                      fillColor: isDarkMode ? Colors.grey[800] : context.colors.bgPrimary.normal.focused.withAlpha(8),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: BorderSide(
                          color: isDarkMode ? Colors.grey[700]! : context.colors.bgPrimary.normal.focused.withAlpha(30),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: BorderSide(
                          color: isDarkMode ? Colors.grey[700]! : context.colors.bgPrimary.normal.focused.withAlpha(30),
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: BorderSide(
                          color: context.colors.bgPrimary.normal.defaultColor,
                          width: 1.5,
                        ),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide: const BorderSide(color: Colors.red),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.r),
                        borderSide:
                            const BorderSide(color: Colors.red, width: 1.5),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 12.h,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return context.l10n.task_required;
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 20.h),
                  // Buttons Row
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(dialogContext),
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                            side: BorderSide(
                              color: isDarkMode ? Colors.grey[700]! : context.colors.bgPrimary.normal.focused.withAlpha(60),
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          child: Text(
                            context.l10n.cancel,
                            style: context.textStyles.titleMedium?.copyWith(
                              fontSize: 14.sp,
                              color: isDarkMode ? Colors.grey[400] : context.colors.bgPrimary.normal.focused.withAlpha(160),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            if (formKey.currentState!.validate()) {
                              Navigator.pop(dialogContext);
                              context.read<TasksBlocBloc>().add(
                                AddTaskEvent(
                                  inputs: AddTaskInputs(
                                    todo: controller.text.trim(),
                                    completed: false,
                                    userId: widget.projectData.id ?? 5,
                                  ),
                                ),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                            backgroundColor:
                                context.colors.bgPrimary.normal.defaultColor,
                            foregroundColor: AppPalette.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          child: Text(
                            context.l10n.add,
                            style: context.textStyles.titleMedium?.copyWith(
                              fontSize: 14.sp,
                              color: AppPalette.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final project = widget.projectData;
    final String projectTitle =
        '${project.firstName ?? ''} ${project.lastName ?? ''}';
    final String companyName = project.company?.name ?? '';
    final String department = project.company?.department ?? '';

    return Scaffold(
      backgroundColor: isDarkMode ? Colors.grey[900] : AppPalette.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: isDarkMode ? Colors.grey[900] : AppPalette.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: isDarkMode ? AppPalette.white : context.colors.bgPrimary.normal.focused,
            size: 20.r,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          context.l10n.project_details,
          style: context.textStyles.text3XlBold.copyWith(
            fontSize: 20.sp,
            color: isDarkMode ? AppPalette.white : context.colors.bgPrimary.normal.focused,
          ),
        ),
      ),
      floatingActionButton: BlocBuilder<TasksBlocBloc, TasksBlocState>(
        builder: (context, state) {
          if (state is TasksBlocLoaded || state is TasksBlocAddTaskFailure) {
            return FloatingActionButton(
              onPressed: () => _showAddTaskDialog(isDarkMode),
              backgroundColor: context.colors.bgPrimary.normal.defaultColor,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Icon(
                Icons.add_rounded,
                color: AppPalette.white,
                size: 28.r,
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
      body: SafeArea(
        child: BlocConsumer<TasksBlocBloc, TasksBlocState>(
          listener: (context, state) {
            if (state is TasksBlocFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: context.colors.bgPrimary.normal.focused,
                ),
              );
            }
            if (state is TasksBlocAddTaskFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red.shade600,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                ),
              );
            }
          },
          builder: (context, state) {
            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Container(
                      padding: EdgeInsets.all(16.w),
                      decoration: BoxDecoration(
                        color: isDarkMode ? Colors.grey[850] : AppPalette.white,
                        borderRadius: BorderRadius.circular(16.r),
                        border: Border.all(
                          color: isDarkMode ? Colors.transparent : context.colors.bgPrimary.normal.focused.withAlpha(20),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(8),
                            blurRadius: 12.r,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Hero(
                                tag: 'avatar_${project.id}',
                                child: CircleAvatar(
                                  radius: 24.r,
                                  backgroundColor: context
                                      .colors
                                      .bgPrimary
                                      .normal
                                      .defaultColor
                                      .withAlpha(30),
                                  backgroundImage:
                                      project.image != null &&
                                          project.image != '...'
                                      ? NetworkImage(project.image!)
                                      : null,
                                  child: project.image == '...'
                                      ? Icon(
                                          Icons.work_outline_rounded,
                                          color: context
                                              .colors
                                              .bgPrimary
                                              .normal
                                              .defaultColor,
                                        )
                                      : null,
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      projectTitle,
                                      style: context.textStyles.text3XlBold.copyWith(
                                        fontSize: 18.sp,
                                        color: isDarkMode ? AppPalette.white : context.colors.bgPrimary.normal.focused,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      companyName,
                                      style: context.textStyles.titleMedium?.copyWith(
                                        fontSize: 13.sp,
                                        color: isDarkMode ? Colors.grey[400] : context.colors.bgPrimary.normal.focused.withAlpha(150),
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16.h),
                          const Divider(),
                          SizedBox(height: 8.h),
                          Row(
                            children: [
                              Icon(
                                Icons.domain_rounded,
                                size: 16.r,
                                color: isDarkMode ? Colors.grey[400] : context.colors.bgPrimary.normal.focused.withAlpha(120),
                              ),
                              SizedBox(width: 6.w),
                              Text(
                                department,
                                style: context.textStyles.titleMedium?.copyWith(
                                  fontSize: 13.sp,
                                  color: isDarkMode ? Colors.grey[400] : context.colors.bgPrimary.normal.focused.withAlpha(180),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 8.h,
                    ),
                    child: Text(
                      context.l10n.project_tasks,
                      style: context.textStyles.text3XlBold.copyWith(
                        fontSize: 18.sp,
                        color: isDarkMode ? AppPalette.white : context.colors.bgPrimary.normal.focused,
                      ),
                    ),
                  ),
                ),

                if (state is TasksBlocLoading)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.only(top: 40.h),
                      child: const Center(child: CircularProgressIndicator()),
                    ),
                  )
                else if (state is TasksBlocFailure)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.only(top: 40.h),
                      child: Center(
                        child: Text(
                          state.message,
                          style: context.textStyles.titleMedium?.copyWith(
                            color: isDarkMode ? AppPalette.white : context.colors.bgPrimary.normal.focused,
                          ),
                        ),
                      ),
                    ),
                  )
                else if (state is TasksBlocLoaded)
                  _buildTasksList(state.tasks.todos ?? [], isDarkMode)
                else if (state is TasksBlocAddTaskFailure)
                  _buildTasksList(state.tasks.todos ?? [], isDarkMode),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildTasksList(List todos, bool isDarkMode) {
    final tasksList = todos;

    if (tasksList.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.only(top: 40.h),
          child: Center(
            child: Text(
              context.l10n.no_tasks_found,
              style: context.textStyles.titleMedium?.copyWith(
                fontSize: 14.sp,
                color: isDarkMode ? Colors.grey[500] : context.colors.bgPrimary.normal.focused.withAlpha(150),
              ),
            ),
          ),
        ),
      );
    }

    return SliverPadding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate((context, index) {
          final task = tasksList[index];
          final bool isCompleted = task.completed ?? false;

          return Padding(
            padding: EdgeInsets.only(bottom: 10.h),
            child: Container(
              padding: EdgeInsets.all(14.w),
              decoration: BoxDecoration(
                color: isDarkMode ? Colors.grey[850] : AppPalette.white,
                borderRadius: BorderRadius.circular(12.r),
                border: Border.all(
                  color: isDarkMode ? Colors.transparent : context.colors.bgPrimary.normal.focused.withAlpha(15),
                ),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      context.read<TasksBlocBloc>().add(
                        UpdateTaskEvent(
                          inputs: UpdateTaskInputs(
                            taskId: task.id.toString(),
                            completed: !isCompleted,
                          ),
                        ),
                      );
                    },
                    child: Icon(
                      isCompleted
                          ? Icons.check_circle_rounded
                          : Icons.radio_button_unchecked_rounded,
                      color: isCompleted
                          ? context.colors.bgPrimary.normal.defaultColor
                          : isDarkMode ? Colors.grey[500] : context.colors.bgPrimary.normal.focused.withAlpha(100),
                      size: 22.r,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      task.todo ?? '',
                      style: context.textStyles.titleMedium?.copyWith(
                        fontSize: 14.sp,
                        decoration: isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                        color: isCompleted
                            ? isDarkMode ? Colors.grey[500] : context.colors.bgPrimary.normal.focused.withAlpha(120)
                            : isDarkMode ? AppPalette.white : context.colors.bgPrimary.normal.focused,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8.w,
                      vertical: 4.h,
                    ),
                    decoration: BoxDecoration(
                      color: isCompleted
                          ? context.colors.bgPrimary.normal.defaultColor
                                .withAlpha(20)
                          : isDarkMode ? Colors.grey[800] : context.colors.bgPrimary.normal.focused.withAlpha(20),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Text(
                      isCompleted
                          ? context.l10n.task_done
                          : context.l10n.task_todo,
                      style: context.textStyles.titleMedium?.copyWith(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.bold,
                        color: isCompleted
                            ? context.colors.bgPrimary.normal.defaultColor
                            : isDarkMode ? Colors.grey[400] : context.colors.bgPrimary.normal.focused,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }, childCount: tasksList.length),
      ),
    );
  }
}
