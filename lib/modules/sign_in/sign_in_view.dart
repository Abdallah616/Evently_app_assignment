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

class SignInView extends StatefulWidget {
  const SignInView({super.key});

  @override
  State<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = Provider.of<SettingsProvider>(context);
    final isDark = provider.isDark();
    return Scaffold(
      appBar: AppBar(title: Assets.images.eventlyLogo.image(width: 145)),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            spacing: 24,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 30),
              Text(
                AppStrings.loginToAccount,
                style: theme.textTheme.headlineSmall,
              ),
              Column(
                spacing: 16,
                children: [
                  AppTextFormField(
                    controller: _emailController,
                    maxLines: 1,
                    hintText: AppStrings.enterEmail,
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Assets.icons.smsIcn.svg(),
                    ),
                  ),
                  AppTextFormField(
                    controller: _passwordController,
                    isPassword: true,
                    maxLines: 1,
                    hintText: AppStrings.enterPassword,
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Assets.icons.lockIcn.svg(),
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutingNames.forgotPassword);
                },
                child: Text(
                  AppStrings.forgetPasswordQuestion,
                  textAlign: TextAlign.end,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.primary,
                    decoration: TextDecoration.underline,
                    decorationThickness: 2,
                    decorationColor: AppColors.primary,
                  ),
                ),
              ),
              SizedBox(height: 24),
              AppButtonWidget(
                backgroundColor: isDark
                    ? AppColors.primaryDark
                    : AppColors.primary,
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final data = AuthDataRequest(
                      email: _emailController.text,
                      password: _passwordController.text,
                    );

                    EasyLoading.show();
                    FirebaseAuthService.signIn(data).then((value) {
                      EasyLoading.dismiss();
                      if (value) {
                        navigatorKey.currentState!.pushNamedAndRemoveUntil(
                          AppRoutingNames.layout,
                          (route) => false,
                        );
                      }
                    });
                  }
                },
                child: Text(
                  AppStrings.login,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: AppColors.white,
                  ),
                ),
              ),
              SizedBox(height: 12),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: AppStrings.dontHaveAccount,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.secTextColor,
                      ),
                    ),
                    WidgetSpan(
                      child: Bounceable(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutingNames.register,
                          );
                        },
                        child: Text(
                          AppStrings.signup,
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
              SizedBox(height: 12),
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
              SizedBox(height: 12),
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
                      AppStrings.loginWithGoogle,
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
