import 'package:flutter/material.dart';

import '../theme/connect_colors.dart';
import '../theme/connect_radius.dart';

/// Connect's button hierarchy. Prefer [primary] for the one obvious
/// primary action on a screen; [secondary] for supporting actions;
/// [text] for the lowest-emphasis action; [destructive] for
/// irreversible or dangerous actions.
enum ConnectButtonVariant { primary, secondary, text, destructive }

/// A pressable button with Connect's press-scale micro-interaction,
/// loading state, and disabled state built in.
class ConnectButton extends StatefulWidget {
  const ConnectButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = ConnectButtonVariant.primary,
    this.icon,
    this.loading = false,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final ConnectButtonVariant variant;
  final IconData? icon;
  final bool loading;
  final bool expand;

  @override
  State<ConnectButton> createState() => _ConnectButtonState();
}

class _ConnectButtonState extends State<ConnectButton> {
  double _scale = 1;

  bool get _disabled => widget.onPressed == null || widget.loading;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final textTheme = Theme.of(context).textTheme;

    Color bg;
    Color fg;

    switch (widget.variant) {
      case ConnectButtonVariant.primary:
        bg = colors.brandPrimary;
        fg = colors.textInverse;
        break;
      case ConnectButtonVariant.secondary:
        bg = colors.brandPrimarySubtle;
        fg = colors.brandPrimary;
        break;
      case ConnectButtonVariant.text:
        bg = Colors.transparent;
        fg = colors.brandPrimary;
        break;
      case ConnectButtonVariant.destructive:
        bg = colors.error;
        fg = colors.textInverse;
        break;
    }

    if (_disabled && !widget.loading) {
      bg = widget.variant == ConnectButtonVariant.text
          ? Colors.transparent
          : colors.borderSubtle;
      fg = colors.textDisabled;
    }

    final child = widget.loading
        ? SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(fg),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: 18, color: fg),
                const SizedBox(width: 8),
              ],
              Text(
                widget.label,
                style: textTheme.labelLarge?.copyWith(color: fg, fontSize: 15),
              ),
            ],
          );

    return GestureDetector(
      onTapDown: _disabled ? null : (_) => setState(() => _scale = 0.97),
      onTapCancel: _disabled ? null : () => setState(() => _scale = 1),
      onTapUp: _disabled ? null : (_) => setState(() => _scale = 1),
      onTap: _disabled ? null : widget.onPressed,
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: Container(
          width: widget.expand ? double.infinity : null,
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: ConnectRadius.mdRadius,
          ),
          alignment: Alignment.center,
          child: child,
        ),
      ),
    );
  }
}
