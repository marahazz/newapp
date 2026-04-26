// Premium button widget with gradient and animation
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class PremiumButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool isOutlined;
  final Color? color;

  const PremiumButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.isOutlined = false,
    this.color,
  });

  @override
  State<PremiumButton> createState() => _PremiumButtonState();
}

class _PremiumButtonState extends State<PremiumButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onPressed,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        transform: Matrix4.identity()..scale(_isPressed ? 0.95 : 1.0),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        decoration: BoxDecoration(
          gradient: widget.isOutlined ? null : LinearGradient(
            colors: widget.color != null 
              ? [widget.color!, widget.color!.withValues(alpha: 0.8)]
              : [AppTheme.jordanianGreen, AppTheme.jordanianGreen.withValues(alpha: 0.8)],
          ),
          color: widget.isOutlined ? Colors.transparent : null,
          borderRadius: BorderRadius.circular(16),
          border: widget.isOutlined ? Border.all(
            color: widget.color ?? AppTheme.jordanianGreen,
            width: 2,
          ) : null,
          boxShadow: widget.isOutlined ? null : [
            BoxShadow(
              color: (widget.color ?? AppTheme.jordanianGreen).withValues(alpha: 0.4),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (widget.icon != null) ...[
              Icon(
                widget.icon,
                color: widget.isOutlined 
                  ? (widget.color ?? AppTheme.jordanianGreen)
                  : Colors.black,
                size: 22,
              ),
              const SizedBox(width: 10),
            ],
            Text(
              widget.text,
              style: TextStyle(
                color: widget.isOutlined 
                  ? (widget.color ?? AppTheme.jordanianGreen)
                  : Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
