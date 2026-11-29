import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/localization/context_extensions.dart';

class MapFilterChips extends StatelessWidget {
  final List<String> categories;
  final String selectedFilter;
  final ValueChanged<String> onFilterChanged;

  const MapFilterChips({
    super.key,
    required this.categories,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  String _localizeFilter(BuildContext context, String cat) {
    switch (cat) {
      case 'All':
        return context.loc.mapFilterAll;
      case 'Erection':
        return context.loc.mapFilterErection;
      case 'Dismantling':
        return context.loc.mapFilterDismantling;
      case 'Standing':
        return context.loc.mapFilterStanding;
      case 'Inspection':
        return context.loc.mapFilterInspection;
      default:
        return cat;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 34.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, _) => SizedBox(width: 6.w),
        itemBuilder: (context, index) {
          final cat = categories[index];
          final isSelected = selectedFilter == cat;
          return GestureDetector(
            onTap: () => onFilterChanged(cat),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.white,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.border,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.25),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: Text(
                _localizeFilter(context, cat),
                style: TextStyle(
                  fontSize: 12.5.sp,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  color: isSelected ? Colors.white : AppColors.textSecondary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
