import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/models/category_model.dart';
import 'package:evently_app_c21/provider/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TabItem extends StatelessWidget {
  final bool isSelected;
  final CategoryModel categoryModel;

  const TabItem({
    super.key,
    required this.categoryModel,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = Provider.of<SettingsProvider>(context);
    final isDark = provider.isDark();
    return Container(
      padding: .symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: .circular(16),
        color: isSelected
            ? theme.primaryColor
            : isDark
            ? AppColors.backGroundDark
            : AppColors.white,
      ),
      alignment: .center,
      child: Row(
        spacing: 8,
        mainAxisAlignment: .center,
        children: [
          Icon(
            categoryModel.icon,
            size: 24,
            color: isSelected ? AppColors.white : theme.primaryColor,
          ),
          Text(
            categoryModel.title,
            style: theme.textTheme.bodyLarge!.copyWith(
              color: isSelected
                  ? AppColors.white
                  : isDark
                  ? AppColors.mainTextColorDark
                  : AppColors.mainTextColor,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
