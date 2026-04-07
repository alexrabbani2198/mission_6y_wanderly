import 'package:flutter/material.dart';

class AppTextField extends StatefulWidget {
  final String label;
  final String hintText;
  final Color? fontColor;
  final bool obscureText;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final Widget? suffixIcon;
  final bool isRequired;
  final bool isPassword;

  const AppTextField({
    super.key,
    required this.label,
    required this.hintText,
    this.fontColor,
    this.obscureText = false,
    this.controller,
    this.keyboardType,
    this.suffixIcon,
    this.isRequired = false,
    this.isPassword = false,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool obscure = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: widget.label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: widget.fontColor ?? theme.primaryColor,
                ),
              ),
              if (widget.isRequired)
                TextSpan(
                  text: ' *',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.red,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),

        TextField(
          controller: widget.controller,
          keyboardType: widget.keyboardType,
          obscureText: widget.isPassword ? obscure : widget.obscureText,
          decoration: InputDecoration(
            hintText: widget.hintText,
            suffixIcon: widget.isPassword
                ? IconButton(
                    icon: Icon(
                      obscure ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        obscure = !obscure;
                      });
                    },
                  )
                : widget.suffixIcon,
          ),
        ),

        const SizedBox(height: 10),
      ],
    );
  }
}
