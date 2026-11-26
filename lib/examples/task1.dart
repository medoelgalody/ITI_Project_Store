import 'package:flutter/material.dart';

void main() {
  runApp(const GroceryApp());
}

class GroceryApp extends StatelessWidget {
  const GroceryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      home: const WelcomePage(),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            children: [
              // Illustration
              Expanded(
                flex: 62,
                child: Center(
                  child: SizedBox(
                    width: size.width * .94,
                    height: size.height * .52,
                    child: CustomPaint(
                      painter: GroceryIllustrationPainter(),
                    ),
                  ),
                ),
              ),

              // Welcome text
              const Expanded(
                flex: 19,
                child: _WelcomeText(),
              ),

              // Buttons
              Expanded(
                flex: 19,
                child: Column(
                  children: [
                    const SizedBox(height: 2),

                    SizedBox(
                      width: double.infinity,
                      height: 32,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF5B00),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Text(
                          'Sign up',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 9),

                    SizedBox(
                      width: double.infinity,
                      height: 32,
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFFFF5B00),
                          side: const BorderSide(
                            color: Color(0xFFFF5B00),
                            width: 1,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Text(
                          'Sign in',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _WelcomeText extends StatelessWidget {
  const _WelcomeText();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const Text(
          'Welcome to our app',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFF864B23),
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          'Shop online and get groceries\n'
              'delivered from stores to your home\n'
              'in as fast as 1 hour .',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: const Color(0xFF864B23).withOpacity(.9),
            fontSize: 9.5,
            height: 1.45,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}


// ============================================================
// Illustration
// ============================================================

class GroceryIllustrationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / 240;
    final sy = size.height / 290;

    canvas.save();
    canvas.scale(sx, sy);

    final orange = const Color(0xFFFFA333);
    final darkOrange = const Color(0xFFBE382B);
    final skin = const Color(0xFFFFC04D);
    final red = const Color(0xFFAF292D);
    final basket = const Color(0xFFF8D88C);

    // Small decorative dots
    _circle(canvas, 19, 252, 5.5, const Color(0xFFFFA12C));
    _circle(canvas, 209, 252, 4.5, const Color(0xFFFFA12C));
    _circle(canvas, 219, 252, 4.5, const Color(0xFFFFB34B));

    // -------------------------
    // Person
    // -------------------------

    // Back leg
    final backLeg = Path()
      ..moveTo(36, 123)
      ..lineTo(18, 112)
      ..lineTo(27, 137)
      ..lineTo(42, 132)
      ..close();

    canvas.drawPath(
      backLeg,
      Paint()..color = red,
    );

    // Orange dress/body
    final body = Path()
      ..moveTo(54, 101)
      ..cubicTo(42, 107, 40, 118, 45, 130)
      ..cubicTo(51, 143, 61, 157, 70, 162)
      ..lineTo(69, 193)
      ..lineTo(90, 193)
      ..lineTo(91, 145)
      ..cubicTo(108, 143, 116, 129, 110, 110)
      ..lineTo(99, 96)
      ..close();

    canvas.drawPath(
      body,
      Paint()..color = orange,
    );

    // Front leg
    final leg = Path()
      ..moveTo(69, 183)
      ..lineTo(69, 224)
      ..lineTo(83, 224)
      ..lineTo(91, 190)
      ..close();

    canvas.drawPath(
      leg,
      Paint()..color = red,
    );

    // Shoe
    final shoe = Path()
      ..moveTo(69, 221)
      ..lineTo(82, 221)
      ..lineTo(88, 231)
      ..lineTo(67, 231)
      ..close();

    canvas.drawPath(
      shoe,
      Paint()..color = red,
    );

    // Upper body
    final shirt = Path()
      ..moveTo(62, 72)
      ..lineTo(104, 70)
      ..lineTo(107, 102)
      ..lineTo(70, 104)
      ..close();

    canvas.drawPath(
      shirt,
      Paint()..color = darkOrange,
    );

    // Arm
    final arm = Path()
      ..moveTo(99, 75)
      ..cubicTo(111, 73, 115, 77, 117, 86)
      ..lineTo(122, 68)
      ..lineTo(117, 48)
      ..lineTo(103, 50)
      ..lineTo(104, 69)
      ..close();

    canvas.drawPath(
      arm,
      Paint()..color = red,
    );

    // Hand
    canvas.drawCircle(
      const Offset(118, 43),
      6.5,
      Paint()..color = skin,
    );

    // Apple / item in hand
    canvas.drawCircle(
      const Offset(119, 37),
      5.8,
      Paint()..color = const Color(0xFFFF8034),
    );

    final leaf = Path()
      ..moveTo(121, 32)
      ..quadraticBezierTo(128, 31, 126, 37)
      ..quadraticBezierTo(122, 38, 121, 32);

    canvas.drawPath(
      leaf,
      Paint()..color = const Color(0xFF3C8A3B),
    );

    // Head
    canvas.drawCircle(
      const Offset(72, 70),
      14,
      Paint()..color = skin,
    );

    // Hair
    final hair = Path()
      ..moveTo(59, 64)
      ..quadraticBezierTo(69, 53, 81, 62)
      ..lineTo(79, 70)
      ..quadraticBezierTo(70, 66, 66, 72)
      ..close();

    canvas.drawPath(
      hair,
      Paint()..color = Colors.black,
    );

    // Face / nose
    final nose = Path()
      ..moveTo(78, 70)
      ..quadraticBezierTo(83, 73, 78, 75);

    canvas.drawPath(
      nose,
      Paint()
        ..color = darkOrange
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2,
    );

    // -------------------------
    // Shopping cart
    // -------------------------

    final linePaint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Handle
    final handle = Path()
      ..moveTo(89, 102)
      ..lineTo(108, 102)
      ..lineTo(124, 113)
      ..lineTo(136, 113);

    canvas.drawPath(handle, linePaint);

    // Cart basket
    final cart = Path()
      ..moveTo(108, 113)
      ..lineTo(196, 113)
      ..lineTo(180, 161)
      ..lineTo(127, 161)
      ..close();

    canvas.drawPath(cart, linePaint);

    // Basket top
    canvas.drawLine(
      const Offset(109, 120),
      const Offset(193, 120),
      linePaint,
    );

    // Basket horizontal lines
    for (double y = 129; y <= 151; y += 9) {
      canvas.drawLine(
        Offset(112, y),
        Offset(186 - ((y - 120) * .12), y),
        Paint()
          ..color = Colors.black
          ..style = PaintingStyle.stroke
          ..strokeWidth = .8,
      );
    }

    // Basket vertical lines
    for (double x = 126; x <= 184; x += 18) {
      canvas.drawLine(
        Offset(x, 120),
        Offset(x + 10, 160),
        Paint()
          ..color = Colors.black
          ..style = PaintingStyle.stroke
          ..strokeWidth = .7,
      );
    }

    // Cart bottom
    final bottom = Path()
      ..moveTo(127, 161)
      ..lineTo(119, 176)
      ..lineTo(173, 176)
      ..lineTo(180, 161);

    canvas.drawPath(bottom, linePaint);

    // Cart handle connection
    canvas.drawLine(
      const Offset(124, 113),
      const Offset(116, 131),
      linePaint,
    );

    // Wheels
    _wheel(canvas, 135, 222);
    _wheel(canvas, 166, 222);
    _wheel(canvas, 187, 222);

    // Cart lower frame
    final frame = Path()
      ..moveTo(119, 176)
      ..lineTo(101, 199)
      ..lineTo(115, 219)
      ..lineTo(191, 219);

    canvas.drawPath(frame, linePaint);

    // Inner frame
    canvas.drawLine(
      const Offset(128, 177),
      const Offset(128, 196),
      linePaint,
    );

    canvas.drawLine(
      const Offset(128, 196),
      const Offset(139, 207),
      linePaint,
    );

    // -------------------------
    // Groceries
    // -------------------------

    // Orange fruits
    final fruitColors = [
      const Color(0xFFFFA52E),
      const Color(0xFFFFB33D),
      const Color(0xFFFF8C20),
      const Color(0xFFFFC04B),
    ];

    final fruits = [
      [146.0, 106.0],
      [157.0, 103.0],
      [169.0, 105.0],
      [180.0, 108.0],
      [137.0, 109.0],
      [153.0, 113.0],
      [166.0, 111.0],
      [177.0, 113.0],
      [187.0, 114.0],
    ];

    for (int i = 0; i < fruits.length; i++) {
      canvas.drawCircle(
        Offset(fruits[i][0], fruits[i][1]),
        6,
        Paint()..color = fruitColors[i % fruitColors.length],
      );
    }

    // Small green leaves
    final leafPaint = Paint()..color = const Color(0xFF6C9E3B);

    canvas.drawOval(
      Rect.fromCenter(
        center: const Offset(155, 98),
        width: 8,
        height: 3,
      ),
      leafPaint,
    );

    canvas.drawOval(
      Rect.fromCenter(
        center: const Offset(176, 102),
        width: 8,
        height: 3,
      ),
      leafPaint,
    );

    canvas.restore();
  }

  void _circle(
      Canvas canvas,
      double x,
      double y,
      double radius,
      Color color,
      ) {
    canvas.drawCircle(
      Offset(x, y),
      radius,
      Paint()..color = color,
    );
  }

  void _wheel(Canvas canvas, double x, double y) {
    canvas.drawCircle(
      Offset(x, y),
      3,
      Paint()..color = Colors.black,
    );

    canvas.drawCircle(
      Offset(x, y),
      1,
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}