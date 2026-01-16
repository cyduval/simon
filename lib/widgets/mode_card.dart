import 'dart:math';
import 'package:flutter/material.dart';
import '../models/game_mode.dart';
import '../l10n/app_localizations.dart';

class ModeCard extends StatefulWidget {
  final GameMode mode;
  final VoidCallback onTap;

  const ModeCard({
    super.key,
    required this.mode,
    required this.onTap,
  });

  @override
  State<ModeCard> createState() => _ModeCardState();
}

class _ModeCardState extends State<ModeCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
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
    setState(() => _isPressed = true);
    _controller.forward();
  }

  void _onTapUp(TapUpDetails details) {
    setState(() => _isPressed = false);
    _controller.reverse();
    widget.onTap();
  }

  void _onTapCancel() {
    setState(() => _isPressed = false);
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          height: 100,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(_isPressed ? 0.15 : 0.1),
                Colors.white.withOpacity(_isPressed ? 0.08 : 0.05),
              ],
            ),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 1,
            ),
            boxShadow: _isPressed
                ? []
                : [
                    BoxShadow(
                      color: Colors.purpleAccent.withOpacity(0.2),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // Preview des couleurs
                _buildColorPreview(),
                const SizedBox(width: 20),
                // Infos du mode
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Icon(
                            widget.mode.icon,
                            color: Colors.white,
                            size: 22,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            AppLocalizations.of(context).translate(widget.mode.nameKey),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        AppLocalizations.of(context).translate(widget.mode.descriptionKey),
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.7),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                // Flèche
                Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white.withOpacity(0.5),
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildColorPreview() {
    final colorCount = widget.mode.colorCount;
    final colors = widget.mode.colors;
    
    if (colorCount == 4) {
      return _buildClassicPreview(colors);
    } else {
      return _buildCircularPreview(colors, colorCount);
    }
  }

  Widget _buildClassicPreview(List<Color> colors) {
    return SizedBox(
      width: 50,
      height: 50,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildPreviewDot(colors[0], 18, BorderRadius.only(topLeft: Radius.circular(8))),
              const SizedBox(width: 2),
              _buildPreviewDot(colors[1], 18, BorderRadius.only(topRight: Radius.circular(8))),
            ],
          ),
          const SizedBox(height: 2),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildPreviewDot(colors[2], 18, BorderRadius.only(bottomLeft: Radius.circular(8))),
              const SizedBox(width: 2),
              _buildPreviewDot(colors[3], 18, BorderRadius.only(bottomRight: Radius.circular(8))),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCircularPreview(List<Color> colors, int colorCount) {
    const double previewSize = 50;
    const double radius = 16;
    final double dotSize = colorCount > 6 ? 10 : 12;
    const center = previewSize / 2;
    
    return SizedBox(
      width: previewSize,
      height: previewSize,
      child: Stack(
        children: List.generate(colorCount, (index) {
          final angle = (2 * pi * index / colorCount) - pi / 2;
          final x = center + radius * cos(angle) - dotSize / 2;
          final y = center + radius * sin(angle) - dotSize / 2;
          
          return Positioned(
            left: x,
            top: y,
            child: _buildPreviewDot(colors[index], dotSize, BorderRadius.circular(dotSize / 3)),
          );
        }),
      ),
    );
  }

  Widget _buildPreviewDot(Color color, double size, BorderRadius borderRadius) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        borderRadius: borderRadius,
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.5),
            blurRadius: 4,
            spreadRadius: 1,
          ),
        ],
      ),
    );
  }
}
