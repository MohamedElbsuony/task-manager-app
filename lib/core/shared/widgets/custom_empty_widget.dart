import 'package:flutter/material.dart';

class CustomEmptyWidget extends StatefulWidget {
  final String text;
  final TextStyle? textStyle;
  final IconData? icon;
  final double? iconSize;
  final Color? iconColor;

  const CustomEmptyWidget({
    super.key,
    required this.text,
    this.textStyle,
    this.icon = Icons.inbox_rounded,
    this.iconSize,
    this.iconColor,
  });

  @override
  State<CustomEmptyWidget> createState() => _CustomEmptyWidgetState();
}

class _CustomEmptyWidgetState extends State<CustomEmptyWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _floatingAnimation;
  late final Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat(reverse: true);

    _floatingAnimation = Tween<double>(begin: 0.0, end: -100).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine),
    );

    _pulseAnimation = Tween<double>(begin: 0.95, end: 2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final defaultColor = Colors.grey.shade400;
    final activeColor = widget.iconColor ?? defaultColor;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (widget.icon != null) ...[
              AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, _floatingAnimation.value),
                    child: ScaleTransition(
                      scale: _pulseAnimation,
                      child: child,
                    ),
                  );
                },
                child: Container(
                  width: (widget.iconSize ?? 64.0) * 1.5,
                  height: (widget.iconSize ?? 64.0) * 1.5,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        activeColor.withAlpha(35),
                        activeColor.withAlpha(5),
                      ],
                    ),
                  ),
                  child: Icon(
                    widget.icon,
                    size: widget.iconSize ?? 64.0,
                    color: activeColor,
                  ),
                ),
              ),
            ],
            Text(
              widget.text,
              textAlign: TextAlign.center,
              style:
                  widget.textStyle ??
                  TextStyle(
                    fontSize: 16.0,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade600,
                    letterSpacing: -0.2,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
