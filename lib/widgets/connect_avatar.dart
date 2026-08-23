import 'package:flutter/material.dart';

import '../theme/connect_colors.dart';

/// Connect's signature "availability" avatar: a soft pulsing ring plus
/// a status dot on people who are available right now. This is the
/// visual signature tying into the Design Bible's "ALIVE" trait —
/// used sparingly (avatars only), never as generic decoration.
///
/// Respects the platform's reduced-motion accessibility setting.
class ConnectAvatar extends StatefulWidget {
  const ConnectAvatar({
    super.key,
    required this.imageUrl,
    this.size = 46,
    this.availableNow = false,
    this.showRing = true,
  });

  final String imageUrl;
  final double size;
  final bool availableNow;
  final bool showRing;

  @override
  State<ConnectAvatar> createState() => _ConnectAvatarState();
}

class _ConnectAvatarState extends State<ConnectAvatar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<ConnectColors>()!;
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    final ringBox = widget.size + 8;
    final showPulse = widget.availableNow && widget.showRing && !reduceMotion;

    return SizedBox(
      width: ringBox,
      height: ringBox,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          if (showPulse)
            AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final t = _controller.value;
                return Opacity(
                  opacity: (1 - t).clamp(0.0, 0.4),
                  child: Transform.scale(
                    scale: 1 + t * 0.35,
                    child: Container(
                      width: widget.size,
                      height: widget.size,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: colors.success, width: 2),
                      ),
                    ),
                  ),
                );
              },
            ),
          Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.brandPrimarySoft,
              image: DecorationImage(
                image: NetworkImage(widget.imageUrl),
                fit: BoxFit.cover,
              ),
              border: Border.all(color: colors.surfacePrimary, width: 2),
            ),
          ),
          if (widget.availableNow)
            Positioned(
              bottom: 2,
              right: 2,
              child: Container(
                width: 11,
                height: 11,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: colors.success,
                  border: Border.all(color: colors.surfacePrimary, width: 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
