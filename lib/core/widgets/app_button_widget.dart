import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

class AppButtonWidget extends StatelessWidget {
  final Widget child;
  final void Function()? onPressed;
  final Color? backgroundColor;

  const AppButtonWidget({
    super.key,
    this.onPressed,
    this.backgroundColor,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Bounceable(
      onTap: onPressed,
      child: Container(
        height: 48,
        width: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: onPressed == null
              ? AppColors.disabled
              : backgroundColor ?? theme.primaryColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: child,
      ),
    );
  }
}
