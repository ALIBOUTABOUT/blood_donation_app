import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'dart:math' show Random;

class BloodDropAnimation extends StatefulWidget {
  final VoidCallback onAnimationComplete;

  const BloodDropAnimation({
    Key? key,
    required this.onAnimationComplete,
  }) : super(key: key);

  @override
  _BloodDropAnimationState createState() => _BloodDropAnimationState();
}

class _BloodDropAnimationState extends State<BloodDropAnimation>
    with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _rippleController;
  late Animation<double> _dropAnimation;
  late Animation<double> _splashAnimation;
  late Animation<double> _rippleAnimation;
  final List<BloodDrop> _drops = [];
  final Random _random = Random();

  @override
  void initState() {
    super.initState();
    _mainController = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    );

    _rippleController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _dropAnimation = Tween<double>(begin: -100, end: 300).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: Interval(0.0, 0.6, curve: Curves.easeIn),
      ),
    );

    _splashAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: Interval(0.6, 0.8, curve: Curves.easeOut),
      ),
    );

    _rippleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _rippleController,
        curve: Curves.easeOut,
      ),
    );

    _mainController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        widget.onAnimationComplete();
      }
    });

    // Create multiple drops
    for (int i = 0; i < 5; i++) {
      _drops.add(BloodDrop(
        offset: Offset(
          _random.nextDouble() * 200 - 100,
          -100 - _random.nextDouble() * 100,
        ),
        size: 20 + _random.nextDouble() * 30,
        delay: _random.nextDouble() * 0.5,
      ));
    }

    _mainController.forward();
    _rippleController.repeat();
  }

  @override
  void dispose() {
    _mainController.dispose();
    _rippleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      child: AnimatedBuilder(
        animation: Listenable.merge([_mainController, _rippleController]),
        builder: (context, child) {
          return Stack(
            children: [
              // Ripple effect
              ...List.generate(3, (index) {
                return Positioned(
                  left: MediaQuery.of(context).size.width / 2 - 150,
                  top: 300,
                  child: Opacity(
                    opacity: (1 - _rippleAnimation.value) * 0.3,
                    child: Transform.scale(
                      scale: 1 + _rippleAnimation.value * 0.5,
                      child: Container(
                        width: 300,
                        height: 300,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFFD32F2F).withOpacity(0.1),
                        ),
                      ),
                    ),
                  ),
                );
              }),
              // Blood drops
              ..._drops.map((drop) {
                final progress = math.max(0, _mainController.value - drop.delay);
                final y = drop.offset.dy + (300 - drop.offset.dy) * progress;
                return Positioned(
                  left: MediaQuery.of(context).size.width / 2 + drop.offset.dx,
                  top: y,
                  child: Transform.rotate(
                    angle: math.pi,
                    child: CustomPaint(
                      size: Size(drop.size, drop.size * 1.4),
                      painter: BloodDropPainter(
                        color: Color(0xFFD32F2F).withOpacity(
                          1 - (progress - 0.6).clamp(0, 0.4) * 2.5,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
              // Splash effect
              if (_splashAnimation.value > 0)
                Positioned(
                  left: MediaQuery.of(context).size.width / 2 - 100,
                  top: 300,
                  child: Opacity(
                    opacity: _splashAnimation.value,
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFD32F2F).withOpacity(0.3),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class BloodDrop {
  final Offset offset;
  final double size;
  final double delay;

  BloodDrop({
    required this.offset,
    required this.size,
    required this.delay,
  });
}

class BloodDropPainter extends CustomPainter {
  final Color color;

  BloodDropPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(size.width / 2, 0)
      ..quadraticBezierTo(
        size.width,
        size.height * 0.3,
        size.width / 2,
        size.height,
      )
      ..quadraticBezierTo(
        0,
        size.height * 0.3,
        size.width / 2,
        0,
      );

    canvas.drawPath(path, paint);

    // Add shine effect
    final shinePaint = Paint()
      ..color = Colors.white.withOpacity(0.3)
      ..style = PaintingStyle.fill;

    final shinePath = Path()
      ..moveTo(size.width * 0.3, size.height * 0.1)
      ..quadraticBezierTo(
        size.width * 0.5,
        size.height * 0.2,
        size.width * 0.7,
        size.height * 0.1,
      )
      ..quadraticBezierTo(
        size.width * 0.5,
        0,
        size.width * 0.3,
        size.height * 0.1,
      );

    canvas.drawPath(shinePath, shinePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
} 