import 'package:flutter/material.dart';

class GameButton extends StatefulWidget {
  final Color color;
  final double size;
  final BorderRadius borderRadius;
  final bool isActive;
  final VoidCallback onPressed;
  final bool enabled;

  const GameButton({
    super.key,
    required this.color,
    required this.size,
    required this.borderRadius,
    required this.isActive,
    required this.onPressed,
    this.enabled = true,
  });

  @override
  State<GameButton> createState() => _GameButtonState();
}

class _GameButtonState extends State<GameButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    if (!widget.enabled) return;
    setState(() => _isPressed = true);
    _controller.forward();
  }

  void _onTapUp(TapUpDetails details) {
    if (!widget.enabled) return;
    setState(() => _isPressed = false);
    _controller.reverse();
    widget.onPressed();
  }

  void _onTapCancel() {
    setState(() => _isPressed = false);
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final isLit = widget.isActive || _isPressed;
    
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            borderRadius: widget.borderRadius,
            color: widget.color,
            boxShadow: isLit
                ? [
                    BoxShadow(
                      color: widget.color.withOpacity(0.8),
                      blurRadius: 30,
                      spreadRadius: 10,
                    ),
                    BoxShadow(
                      color: widget.color.withOpacity(0.6),
                      blurRadius: 60,
                      spreadRadius: 20,
                    ),
                  ]
                : [
                    BoxShadow(
                      color: widget.color.withOpacity(0.3),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
            gradient: isLit
                ? RadialGradient(
                    center: Alignment.center,
                    radius: 0.8,
                    colors: [
                      Colors.white.withOpacity(0.8),
                      widget.color,
                    ],
                  )
                : RadialGradient(
                    center: const Alignment(-0.3, -0.3),
                    radius: 1.2,
                    colors: [
                      widget.color,
                      widget.color.withOpacity(0.7),
                    ],
                  ),
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: widget.borderRadius,
              border: Border.all(
                color: isLit
                    ? Colors.white.withOpacity(0.5)
                    : Colors.white.withOpacity(0.2),
                width: isLit ? 3 : 2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
