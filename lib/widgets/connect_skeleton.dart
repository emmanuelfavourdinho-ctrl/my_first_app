import 'package:flutter/material.dart';

import '../theme/connect_colors.dart';

/// A shimmering placeholder block for content-heavy screens.
/// Use to build skeletons that mirror the real layout — never a
/// generic spinner for list content.
class ConnectSkeleton extends StatefulWidget {
  const ConnectSkeleton({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 8,
  });

  final double width;
  final double height;
  final double borderRadius;

  @override
  State<ConnectSkeleton> createState() => _ConnectSkeletonState();
}

class _ConnectSkeletonState extends State<ConnectSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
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
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = _controller.value;
        return ClipRRect(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          child: ShaderMask(
            shaderCallback: (rect) {
              return LinearGradient(
                colors: [
                  colors.borderSubtle,
                  colors.bgTertiary,
                  colors.borderSubtle,
                ],
                stops: const [0.25, 0.5, 0.75],
                begin: Alignment(-1 + 4 * t, 0),
                end: Alignment(1 + 4 * t, 0),
              ).createShader(rect);
            },
            child: Container(
              width: widget.width,
              height: widget.height,
              color: Colors.white,
            ),
          ),
        );
      },
    );
  }
}
