import 'package:evently_app_c21/core/config/constants/app_strings.dart';
import 'package:evently_app_c21/core/config/routing/app_routing_name.dart';
import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/core/extension/padding_ext.dart';
import 'package:evently_app_c21/core/firebase_utils/firebase_auth_service.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/core/widgets/app_button_widget.dart';
import 'package:evently_app_c21/core/widgets/app_text_form_field.dart';
import 'package:evently_app_c21/main.dart';
import 'package:evently_app_c21/models/auth_data_request.dart';
import 'package:evently_app_c21/provider/settings_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:provider/provider.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = Provider.of<SettingsProvider>(context);
    final isDark = provider.isDark();
    return Scaffold(
      appBar: AppBar(
        title: Assets.images.eventlyLogo.image(width: 145),
        leading: SizedBox(),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            spacing: 24,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 30),
              Text(
                AppStrings.createAccount,
                style: theme.textTheme.headlineSmall,
              ),
              Column(
                spacing: 16,
                children: [
                  AppTextFormField(
                    controller: _nameController,
                    hintText: AppStrings.enterName,
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Assets.icons.userIcn.svg(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return AppStrings.nameRequired;
                      }
                      return null;
                    },
                  ),
                  AppTextFormField(
                    controller: _emailController,
                    hintText: AppStrings.enterEmail,
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Assets.icons.smsIcn.svg(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return AppStrings.emailRequired;
                      }
                      final emailRegex = RegExp(
                        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                      );
                      if (!emailRegex.hasMatch(value)) {
                        return AppStrings.invalidEmailFormat;
                      }
                      return null;
                    },
                  ),
                  AppTextFormField(
                    controller: _passwordController,
                    isPassword: true,
                    hintText: AppStrings.enterPassword,
                    maxLines: 1,
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Assets.icons.lockIcn.svg(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return AppStrings.passwordRequired;
                      }
                      final passwordRegex = RegExp(
                        r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&#^()_\-+=])[A-Za-z\d@$!%*?&#^()_\-+=]{8,}$',
                      );
                      if (!passwordRegex.hasMatch(value)) {
                        return AppStrings.passwordValidationMsg;
                      }
                      return null;
                    },
                  ),
                  AppTextFormField(
                    controller: _confirmPasswordController,
                    isPassword: true,
                    hintText: AppStrings.confirmPasswordHint,
                    maxLines: 1,
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Assets.icons.lockIcn.svg(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return AppStrings.passwordRequired;
                      }
                      if (value != _passwordController.text) {
                        return AppStrings.passwordsDoNotMatch;
                      }
                      return null;
                    },
                  ),
                ],
              ),
              AppButtonWidget(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final dataRequest = AuthDataRequest(
                      name: _nameController.text.trim(),
                      email: _emailController.text,
                      password: _passwordController.text,
                    );

                    EasyLoading.show();
                    final response = await FirebaseAuthService.signUp(
                      dataRequest,
                    );

                    EasyLoading.dismiss();

                    if (response == true) {
                      navigatorKey.currentState!.pushNamedAndRemoveUntil(
                        AppRoutingNames.layout,
                        (route) => false,
                      );
                    }
                  }
                },
                child: Text(
                  AppStrings.signUp,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: AppColors.white,
                  ),
                ),
              ),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: AppStrings.alreadyHaveAccount,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.secTextColor,
                      ),
                    ),
                    WidgetSpan(
                      child: Bounceable(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          AppStrings.login,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: AppColors.primary,
                            decoration: TextDecoration.underline,
                            decorationThickness: 2,
                            decorationColor: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(child: Divider(color: AppColors.stroke)),
                  Text(
                    AppStrings.or,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  Expanded(child: Divider(color: AppColors.stroke)),
                ],
              ),
              AppButtonWidget(
                backgroundColor: isDark
                    ? AppColors.backGroundDark
                    : AppColors.white,
                onPressed: () async {
                  EasyLoading.show();
                  final response = await FirebaseAuthService.signInWithGoogle();
                  EasyLoading.dismiss();

                  if (response) {
                    navigatorKey.currentState!.pushNamedAndRemoveUntil(
                      AppRoutingNames.layout,
                      (route) => false,
                    );
                  }
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 8,
                  children: [
                    Assets.icons.googleIcn.image(width: 24, height: 24),
                    Text(
                      AppStrings.signUpWithGoogle,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: isDark
                            ? AppColors.primaryDark
                            : AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ).setHorizontalPadding(context, 20, enableMediaQuery: false),
        ),
      ),
    );
  }
}
