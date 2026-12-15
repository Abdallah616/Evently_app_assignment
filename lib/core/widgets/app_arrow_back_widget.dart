import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/provider/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:provider/provider.dart';

class AppArrowBackWidget extends StatelessWidget {
  const AppArrowBackWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<SettingsProvider>(context);
    final isDark = provider.isDark();
    return Bounceable(
      onTap: () {
        Navigator.pop(context);
      },
      child: Container(
        padding: EdgeInsets.all(4),
        margin: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: isDark ? AppColors.backGroundDark : AppColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isDark ? AppColors.strokeDark : AppColors.stroke,
          ),
        ),
        child: Assets.icons.arrowLeftIcn.svg(
          width: 24,
          height: 24,
          colorFilter: ColorFilter.mode(
            isDark ? AppColors.white : AppColors.primary,
            .srcIn,
          ),
        ),
      ),
    );
  }
}
