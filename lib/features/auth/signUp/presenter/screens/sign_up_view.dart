import 'package:e_commerce/core/gen/assets.gen.dart';
import 'package:e_commerce/core/routes/app_routes.dart';
import 'package:e_commerce/core/theme/app_colors.dart';
import 'package:e_commerce/core/widgets/app_elevated_button.dart';
import 'package:e_commerce/core/widgets/app_text_field.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignUpView> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();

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
        child: SafeArea( 
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                spacing: 45,
                crossAxisAlignment: .center,
                mainAxisAlignment: .center,
                children: [
                  SizedBox(),
                  Assets.images.routeLogo.image(width: 250),
                  Column(
                    spacing: 32,
                    crossAxisAlignment: .start,
                    mainAxisAlignment: .start,
                    children: [
                      Column(
                        spacing: 26,
                        children: [
                          Column(
                            spacing: 16,
                            crossAxisAlignment: .start,
                            mainAxisAlignment: .start,
                            children: [
                              Text(
                                "Full Name",
                                style: textTheme.titleLarge?.copyWith(
                                  color: AppColors.textOnDark,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              AppTextField(
                                hintText: "enter your full Name",
                                controller: _usernameController,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return "Please enter your full Name";
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                          Column(
                            spacing: 16,
                            crossAxisAlignment: .start,
                            mainAxisAlignment: .start,
                            children: [
                              Text(
                                "E-mail address",
                                style: textTheme.titleLarge?.copyWith(
                                  color: AppColors.textOnDark,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              AppTextField(
                                hintText: "enter your e-mail address",
                                controller: _emailController,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return "Please enter your e-mail address";
                                  }
                                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+')
                                      .hasMatch(value)) {
                                    return "Please enter a valid e-mail address";
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                          Column(
                            spacing: 16,
                            crossAxisAlignment: .start,
                            mainAxisAlignment: .start,
                            children: [
                              Text(
                                "Mobile Number",
                                style: textTheme.titleLarge?.copyWith(
                                  color: AppColors.textOnDark,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              AppTextField(
                                hintText: "enter your mobile number",
                                controller: _mobileController,
                                validator: (value) {
                                  if (value == null || value.trim().isEmpty) {
                                    return "Please enter your mobile number";
                                  }
                                  return null;
                                },
                              ),
                            ],
                          ),
                          Column(
                            spacing: 16,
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
                            text: "Sign up",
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
                                  text: "have an account? ",
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: AppColors.textOnDark,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                TextSpan(
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      Navigator.of(context).pushReplacementNamed(AppRoutes.signInRoute);
                                    },
                                  text: "Login",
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
      ),
    );
  }
}
