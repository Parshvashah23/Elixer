import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class NeonButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;
  final IconData? icon;
  final double? width;
  final Color? color;

  const NeonButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.isOutlined = false,
    this.icon,
    this.width,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final btnColor = color ?? AppTheme.primary;

    return Container(
      width: width ?? double.infinity,
      height: 52,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        boxShadow: onPressed != null && !isLoading && !isOutlined
            ? [
                BoxShadow(
                  color: btnColor.withOpacity(0.35),
                  blurRadius: 16,
                  spreadRadius: -2,
                  offset: const Offset(0, 4),
                ),
              ]
            : [],
        gradient: !isOutlined
            ? LinearGradient(
                colors: [btnColor, btnColor.withOpacity(0.7)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              )
            : null,
        border: isOutlined
            ? Border.all(color: btnColor, width: 1.5)
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(14),
          child: Center(
            child: isLoading
                ? SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: isOutlined ? btnColor : AppTheme.bgBase,
                    ),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (icon != null) ...[
                        Icon(
                          icon,
                          size: 18,
                          color: isOutlined ? btnColor : AppTheme.bgBase,
                        ),
                        const SizedBox(width: 8),
                      ],
                      Text(
                        label,
                        style: AppTheme.labelLarge.copyWith(
                          color: isOutlined ? btnColor : AppTheme.bgBase,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

// Icon-only circular button
class NeonIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final Color? color;
  final double size;

  const NeonIconButton({
    super.key,
    required this.icon,
    this.onTap,
    this.color,
    this.size = 44,
  });

  @override
  Widget build(BuildContext context) {
    final btnColor = color ?? AppTheme.primary;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: btnColor.withOpacity(0.4), width: 1),
          color: btnColor.withOpacity(0.12),
          boxShadow: [
            BoxShadow(
              color: btnColor.withOpacity(0.2),
              blurRadius: 10,
              spreadRadius: -2,
            ),
          ],
        ),
        child: Icon(icon, color: btnColor, size: size * 0.45),
      ),
    );
  }
}
