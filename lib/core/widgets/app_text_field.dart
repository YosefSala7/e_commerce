import 'package:e_commerce/core/gen/assets.gen.dart';
import 'package:e_commerce/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';

class AppTextField extends StatefulWidget {
  AppTextField({
    super.key,
    required this.hintText,
    this.controller,
    this.validator,
    this.isPassword = false,
  });
  String hintText;
  TextEditingController? controller;
  String? Function(String?)? validator;
  bool isPassword;
  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool _obscureText = true;
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,

      obscureText: _obscureText && widget.isPassword,

      maxLines: 1,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.all(16),
        suffixIconConstraints: BoxConstraints(minHeight: 24, maxHeight: 24),
        suffixIcon: widget.isPassword
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Bounceable(
                  onTap: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                  child: _obscureText
                      ? Assets.icons.show.image(
                          width: 24,
                          height: 24,
                          color: AppColors.textDisabled,
                        )
                      : Assets.icons.hide.image(
                          width: 24,
                          height: 24,
                          color: AppColors.textDisabled,
                        ),
                ),
              )
            : null,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16.0)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
        filled: true,
        fillColor: AppColors.background,
        hintText: widget.hintText,
        hintStyle: textTheme.titleSmall?.copyWith(
          color: AppColors.textDisabled,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}
