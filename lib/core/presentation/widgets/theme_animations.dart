import 'package:flutter/material.dart';
import 'dart:math' as math;

class ForestAnimation extends StatefulWidget {
  const ForestAnimation({super.key});

  @override
  State<ForestAnimation> createState() => _ForestAnimationState();
}

class _ForestAnimationState extends State<ForestAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Stack(
      children: [
        // Ground layer
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          height: 150,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0xFF6A994E).withOpacity(0.3),
                  const Color(0xFF6A994E).withOpacity(0.5),
                ],
              ),
            ),
          ),
        ),

        // Trees positioned at bottom
        Positioned(
          bottom: 0,
          left: screenWidth * 0.1,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.rotate(
                angle: math.sin(_controller.value * 2 * math.pi) * 0.02,
                child: child,
              );
            },
            child: _buildTree(70, const Color(0xFF2D5016)),
          ),
        ),
        Positioned(
          bottom: 0,
          right: screenWidth * 0.15,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.rotate(
                angle: -math.sin(_controller.value * 2 * math.pi) * 0.02,
                child: child,
              );
            },
            child: _buildTree(85, const Color(0xFF3A6B1F)),
          ),
        ),
        Positioned(
          bottom: 0,
          left: screenWidth * 0.5,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.rotate(
                angle: math.sin((_controller.value + 0.5) * 2 * math.pi) * 0.02,
                child: child,
              );
            },
            child: _buildTree(60, const Color(0xFF6A994E)),
          ),
        ),

        // Subtle floating leaves
        ...List.generate(4, (index) {
          return Positioned(
            top: 80 + (index * 60.0),
            left: 40 + (index * 70.0),
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(
                    math.sin((_controller.value + index * 0.25) * 2 * math.pi) *
                        15,
                    math.cos((_controller.value + index * 0.25) * 2 * math.pi) *
                        10,
                  ),
                  child: Opacity(
                    opacity: 0.6,
                    child: child,
                  ),
                );
              },
              child: const Text('🍃', style: TextStyle(fontSize: 18)),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildTree(double height, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.park, size: height * 0.8, color: color),
        Container(
          width: height * 0.15,
          height: height * 0.35,
          decoration: BoxDecoration(
            color: const Color(0xFF6D4C41),
            borderRadius: BorderRadius.circular(3),
          ),
        ),
      ],
    );
  }
}

class OceanAnimation extends StatefulWidget {
  const OceanAnimation({super.key});

  @override
  State<OceanAnimation> createState() => _OceanAnimationState();
}

class _OceanAnimationState extends State<OceanAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 5),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Stack(
      children: [
        // Animated waves at bottom
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return CustomPaint(
                size: Size(screenWidth, 180),
                painter: WavePainter(_controller.value),
              );
            },
          ),
        ),

        // Subtle floating fish
        ...List.generate(2, (index) {
          return Positioned(
            top: 120 + (index * 100.0),
            left: 30,
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Transform.translate(
                  offset: Offset(
                    math.sin((_controller.value + index * 0.4) * 2 * math.pi) *
                        80,
                    math.cos((_controller.value + index * 0.4) * 2 * math.pi) *
                        20,
                  ),
                  child: Opacity(
                    opacity: 0.7,
                    child: child,
                  ),
                );
              },
              child: const Text('🐟', style: TextStyle(fontSize: 20)),
            ),
          );
        }),

        // Cleaner bubbles
        ...List.generate(6, (index) {
          return Positioned(
            bottom: -30,
            left: 40 + (index * 50.0),
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                final progress = (_controller.value + index * 0.15) % 1.0;
                return Transform.translate(
                  offset: Offset(
                    math.sin(progress * 2 * math.pi) * 8,
                    -progress * 350,
                  ),
                  child: Opacity(
                    opacity: (1 - progress) * 0.7,
                    child: child,
                  ),
                );
              },
              child: Container(
                width: 8 + (index % 2) * 4,
                height: 8 + (index % 2) * 4,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(0.5),
                  border: Border.all(
                    color: const Color(0xFF00A8CC).withOpacity(0.4),
                    width: 1.5,
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}

class WavePainter extends CustomPainter {
  final double animationValue;

  WavePainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()
      ..color = const Color(0xFF00A8CC).withOpacity(0.4)
      ..style = PaintingStyle.fill;

    final paint2 = Paint()
      ..color = const Color(0xFF006994).withOpacity(0.6)
      ..style = PaintingStyle.fill;

    final path1 = Path();
    final path2 = Path();

    // First wave - smoother
    path1.moveTo(0, size.height * 0.6);
    for (double i = 0; i < size.width; i++) {
      path1.lineTo(
        i,
        size.height * 0.6 +
            math.sin((i / size.width * 3 * math.pi) +
                    (animationValue * 2 * math.pi)) *
                15,
      );
    }
    path1.lineTo(size.width, size.height);
    path1.lineTo(0, size.height);
    path1.close();

    // Second wave - offset
    path2.moveTo(0, size.height * 0.75);
    for (double i = 0; i < size.width; i++) {
      path2.lineTo(
        i,
        size.height * 0.75 +
            math.sin((i / size.width * 3 * math.pi) +
                    (animationValue * 2 * math.pi) +
                    math.pi / 2) *
                12,
      );
    }
    path2.lineTo(size.width, size.height);
    path2.lineTo(0, size.height);
    path2.close();

    canvas.drawPath(path1, paint1);
    canvas.drawPath(path2, paint2);
  }

  @override
  bool shouldRepaint(WavePainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}
