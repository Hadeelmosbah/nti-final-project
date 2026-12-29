import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/style.dart';

class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    required this.labelText,
    required this.hintText,
    this.ispassword = false,
    required this.controller,
    required this.validator,
    this.secure = false,
  });

  final String labelText;
  final String hintText;
  final bool ispassword;

  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool secure;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _isSecure;
  @override
  void initState() {
    super.initState();
    _isSecure = widget.secure;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = AppThemeColors.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = constraints.maxWidth < 360;

        final spacing = isSmallScreen ? 8.0 : 10.0;
        final borderRadius = isSmallScreen ? 12.0 : 15.0;

        final border = OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: colors.line),
        );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.labelText,
              style: AppTextStyles.style14Medium.copyWith(
                color: theme.colorScheme.onSurface,
              ),
            ),

            SizedBox(height: spacing),

            TextFormField(
              controller: widget.controller,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              obscureText: _isSecure,
              validator: widget.validator,
              style: AppTextStyles.style16Regular.copyWith(
                color: theme.colorScheme.onSurface,
              ),

              decoration: InputDecoration(
                hintText: widget.hintText,

                hintStyle: AppTextStyles.style14RegularMuted.copyWith(
                  color: colors.textSecondary,
                ),

                filled: true,
                fillColor: theme.colorScheme.surface,

                contentPadding: EdgeInsets.symmetric(
                  horizontal: isSmallScreen ? 12 : 16,
                  vertical: isSmallScreen ? 14 : 16,
                ),

                enabledBorder: border,

                focusedBorder: border.copyWith(
                  borderSide: BorderSide(
                    color: theme.colorScheme.primary,
                    width: 1.5,
                  ),
                ),
                suffixIcon: widget.ispassword
                    ? IconButton(
                        onPressed: () {
                          setState(() {
                            _isSecure = !_isSecure;
                          });
                        },
                        icon: Icon(
                          _isSecure
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: colors.textSecondary,
                        ),
                      )
                    : null,
              ),
            ),

            SizedBox(height: spacing),
          ],
        );
      },
    );
  }
}
