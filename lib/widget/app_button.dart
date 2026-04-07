import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  final Color? backgroundColor;
  final Color? foregroundColor;
  final String text;
  final VoidCallback? onPressed;
  final Widget? icon;

  const AppButton({
    super.key,
    required this.text,
    this.backgroundColor,
    this.foregroundColor,
    this.onPressed,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          backgroundColor: backgroundColor ?? theme.colorScheme.primary,
          foregroundColor: foregroundColor ?? theme.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: onPressed,
        child: icon == null
            ? Text(
                text,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: foregroundColor ?? theme.primaryColor,
                  fontWeight: FontWeight.w500,
                  fontSize: 18,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  icon!,
                  const SizedBox(width: 10),
                  Text(
                    text,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: foregroundColor ?? theme.primaryColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
