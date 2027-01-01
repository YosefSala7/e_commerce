import 'package:e_commerce/core/gen/assets.gen.dart';
import 'package:e_commerce/core/routes/app_routes.dart';
import 'package:e_commerce/core/theme/app_colors.dart';
import 'package:e_commerce/core/widgets/app_elevated_button.dart';
import 'package:e_commerce/core/widgets/app_text_field.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

class SignInView extends StatefulWidget {
  const SignInView({super.key});

  @override
  State<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInView> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              spacing: 70,
              crossAxisAlignment: .center,
              mainAxisAlignment: .center,
              children: [
                SizedBox(),
                Assets.images.routeLogo.image(width: 250),
                Column(
                  spacing: 30,
                  crossAxisAlignment: .start,
                  mainAxisAlignment: .start,
                  children: [
                    Column(
                      crossAxisAlignment: .start,
                      mainAxisAlignment: .start,
                      spacing: 8,
                      children: [
                        Text(
                          "Welcome Back To Route",
                          style: textTheme.headlineLarge?.copyWith(
                            color: AppColors.textOnDark,
                          ),
                        ),
                        Text(
                          "Please sign in with your mail",
                          style: textTheme.titleMedium?.copyWith(
                            color: AppColors.textOnDark,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ],
                    ),

                    Column(
                      spacing: 28,
                      children: [
                        Column(
                          spacing: 24,
                          crossAxisAlignment: .start,
                          mainAxisAlignment: .start,
                          children: [
                            Text(
                              "Username",
                              style: textTheme.titleLarge?.copyWith(
                                color: AppColors.textOnDark,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            AppTextField(
                              hintText: "enter your name",
                              controller: _usernameController,
                              validator: (value) {
                                if (value == null || value.trim().isEmpty) {
                                  return "Please enter your name";
                                }
                                return null;
                              },
                            ),
                          ],
                        ),
                        Column(
                          spacing: 24,
                          crossAxisAlignment: .start,
                          mainAxisAlignment: .start,
                          children: [
                            Text(
                              "Password",
                              style: textTheme.titleLarge?.copyWith(
                                color: AppColors.textOnDark,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Column(
                              crossAxisAlignment: .end,
                              spacing: 8,
                              children: [
                                AppTextField(
                                  hintText: "enter your password",
                                  controller: _passwordController,
                                  isPassword: true,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Please enter your password";
                                    }
                                    if (value.length < 6) {
                                      return "Password must be at least 6 characters";
                                    }
                                    return null;
                                  },
                                ),
                                Bounceable(
                                  onTap: () {
                                    // Handle forgot password tap
                                  },
                                  child: Text(
                                    "Forgot password",
                                    style: textTheme.titleLarge?.copyWith(
                                      color: AppColors.textOnDark,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    Column(
                      spacing: 16,
                      crossAxisAlignment: .center,
                      mainAxisAlignment: .center,
                      children: [
                        AppElevatedButton(
                          text: "Sign In",
                          onTap: () {
                            if (_formKey.currentState?.validate() ?? false) {
                              // Handle sign in tap
                            }
                          },
                        ),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "Don't have an account? ",
                                style: textTheme.bodyMedium?.copyWith(
                                  color: AppColors.textOnDark,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              TextSpan(
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.pushReplacementNamed(
                                      context,
                                      AppRoutes.signUpRoute,
                                    );
                                  },
                                text: "Create an account",
                                style: textTheme.bodyMedium?.copyWith(
                                  color: AppColors.textOnDark,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
