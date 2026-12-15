import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/provider/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:provider/provider.dart';

class AppTextFormField extends StatefulWidget {
  final String? hintText;
  final Widget? prefixIcon;
  final bool isPassword;
  final int? maxLines;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  const AppTextFormField({
    super.key,
    this.hintText,
    this.prefixIcon,
    this.maxLines,
    this.isPassword = false,
    this.controller,
    this.validator,
  });

  @override
  State<AppTextFormField> createState() => _AppTextFormFieldState();
}

class _AppTextFormFieldState extends State<AppTextFormField> {
  bool isObscure = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = Provider.of<SettingsProvider>(context);
    final isDark = provider.isDark();

    return TextFormField(
      controller: widget.controller,
      obscureText: widget.isPassword ? isObscure : false,
      maxLines: widget.maxLines,
      validator: widget.validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      decoration: InputDecoration(
        hintText: widget.hintText,
        fillColor: isDark ? AppColors.backGroundDark : AppColors.white,
        filled: true,
        hintStyle: theme.textTheme.bodyMedium?.copyWith(
          color: isDark ? AppColors.secTextColorDark : AppColors.secTextColor,
        ),
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.isPassword
            ? Bounceable(
                onTap: () {
                  setState(() {
                    isObscure = !isObscure;
                  });
                },
                child: Icon(
                  !isObscure
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: AppColors.disabled,
                ),
              )
            : SizedBox(),
        border: OutlineInputBorder(
          borderSide: BorderSide(
            color: isDark ? AppColors.strokeDark : AppColors.stroke,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: isDark ? AppColors.strokeDark : AppColors.stroke,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: isDark ? AppColors.strokeDark : AppColors.stroke,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}
