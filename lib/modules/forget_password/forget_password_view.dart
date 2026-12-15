import 'package:evently_app_c21/core/config/constants/app_strings.dart';
import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/core/extension/padding_ext.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/core/widgets/app_arrow_back_widget.dart';
import 'package:evently_app_c21/core/widgets/app_button_widget.dart';
import 'package:flutter/material.dart';

class ForgetPasswordView extends StatelessWidget {
  const ForgetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: AppArrowBackWidget(),
        title: Text(AppStrings.forgetPassword),
      ),
      body: Column(
        spacing: 24,
        children: [
          Assets.images.forgetPasswordImg.image(),
          AppButtonWidget(
            child: Text(
              AppStrings.resetPassword,
              style: theme.textTheme.titleLarge?.copyWith(
                color: AppColors.white,
              ),
            ),
            onPressed: () {},
          ),
        ],
      ).setHorizontalPadding(context, 20, enableMediaQuery: false),
    );
  }
}
