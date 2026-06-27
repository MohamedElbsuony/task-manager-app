import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task_manager/core/localization/extention.dart';
import 'package:task_manager/core/theme/app_typography.dart';
import 'package:task_manager/core/theme/extensions/app_theme_extension.dart';
import 'package:task_manager/core/theme/palette/app_palette.dart';
import 'package:task_manager/features/home/domain/entities/project_tasks_model/todos_entity.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key,
    required this.isCompleted,
    required this.task,
  });

  final bool isCompleted;
  final TodosEntity task;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Container(
        padding: EdgeInsets.all(14.w),
        decoration: BoxDecoration(
          color: AppPalette.white,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: context.colors.bgPrimary.normal.focused.withAlpha(15),
          ),
        ),
        child: Row(
          children: [
            Icon(
              isCompleted
                  ? Icons.check_circle_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: isCompleted
                  ? context.colors.bgPrimary.normal.defaultColor
                  : context.colors.bgPrimary.normal.focused.withAlpha(
                      100,
                    ),
              size: 22.r,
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
                      ? context.colors.bgPrimary.normal.focused.withAlpha(
                          120,
                        )
                      : context.colors.bgPrimary.normal.focused,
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
                    : context.colors.bgPrimary.normal.focused.withAlpha(
                        20,
                      ),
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
                      : context.colors.bgPrimary.normal.focused,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
