import 'package:flutter/material.dart';
import 'weather_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.fromARGB(255, 55, 27, 86), // Purple top
              Color.fromARGB(255, 75, 50, 134),
              Color.fromARGB(255, 126, 20, 183),
              Color.fromARGB(255, 164, 34, 203),
              Color.fromARGB(255, 182, 122, 193), // Light purple bottom
            ],
          ),
        ),

        //Weather Icon and Texts
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(flex: 2),

              // Animated Weather Icon with floating effect
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: Duration(seconds: 2),
                builder: (context, value, child) {
                  return Transform.translate(
                    offset: Offset(0, -10 * (0.5 - (value - 0.5).abs())),
                    child: Opacity(
                      opacity: value,
                      child: WeatherIcon(size: 230),
                    ),
                  );
                },
              ),

              SizedBox(height: 30),

              // Title with fade-in animation
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: Duration(seconds: 2, milliseconds: 500),
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 30 * (1 - value)),
                      child: Text(
                        'Weather',
                        style: TextStyle(
                          fontSize: 52,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 2.0,
                          shadows: [
                            Shadow(
                              blurRadius: 20,
                              color: Colors.black.withOpacity(0.3),
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),

              SizedBox(height: 16),

              // Subtitle with delayed animation
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: Duration(seconds: 3),
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.translate(
                      offset: Offset(0, 20 * (1 - value)),
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'Fore',
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFFFA726),
                                shadows: [
                                  Shadow(
                                    blurRadius: 10,
                                    color: Colors.black.withOpacity(0.2),
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                            ),
                            TextSpan(
                              text: 'Casts',
                              style: TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFFFA726),
                                shadows: [
                                  Shadow(
                                    blurRadius: 10,
                                    color: Colors.black.withOpacity(0.2),
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),

              SizedBox(height: 24),

              // Feature highlights
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: Duration(seconds: 3, milliseconds: 500),
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 32),
                      child: Column(
                        children: [
                          _buildFeatureItem(
                            Icons.location_on,
                            "Real-time location weather",
                          ),
                          SizedBox(height: 12),
                          _buildFeatureItem(
                            Icons.search,
                            "Search any city worldwide",
                          ),
                          SizedBox(height: 12),
                          _buildFeatureItem(
                            Icons.cloud,
                            "Detailed weather information",
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              Spacer(flex: 1),
              // Animated Get Started Button
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: Duration(seconds: 4),
                builder: (context, value, child) {
                  return Opacity(
                    opacity: value,
                    child: Transform.scale(
                      scale: 0.8 + (0.2 * value),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40.0),
                        child: Container(
                          width: double.infinity,
                          height: 60,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Color(0xFFFFA726), Color(0xFFFF8F00)],
                            ),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFFFFA726).withOpacity(0.4),
                                blurRadius: 20,
                                offset: Offset(0, 8),
                              ),
                            ],
                          ),
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => WeatherScreen(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              foregroundColor: Color(0xFF553C9A),
                              elevation: 0,
                              shadowColor: Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Get Started',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.0,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Icon(Icons.arrow_forward_rounded, size: 24),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String text) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Color(0xFFFFA726), size: 24),
        ),
        SizedBox(width: 16),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

// Beautiful Weather Icon Widget
class WeatherIcon extends StatelessWidget {
  final double size;

  const WeatherIcon({super.key, this.size = 200});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: WeatherIconPainter()),
    );
  }
}

class WeatherIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Sun
    paint.color = Color(0xFFFFA726); // Golden yellow

    // Sun circle
    final centerX = size.width * 0.65;
    final centerY = size.height * 0.25;
    final radius = size.width * 0.12;
    final rayLength = size.width * 0.07;

    canvas.drawCircle(Offset(centerX, centerY), radius, paint);

    // Sun rays
    paint.strokeWidth = size.width * 0.008;
    paint.strokeCap = StrokeCap.round;
    paint.style = PaintingStyle.stroke;

    // Top ray (270°)
    canvas.drawLine(
      Offset(centerX, centerY - radius),
      Offset(centerX, centerY - radius - rayLength),
      paint,
    );
    // Top-right ray (315°)
    canvas.drawLine(
      Offset(centerX + radius * 0.707, centerY - radius * 0.707),
      Offset(
        centerX + (radius + rayLength) * 0.707,
        centerY - (radius + rayLength) * 0.707,
      ),
      paint,
    );
    // Right ray (0°)
    canvas.drawLine(
      Offset(centerX + radius, centerY),
      Offset(centerX + radius + rayLength, centerY),
      paint,
    );
    // Top-left ray (225°)
    canvas.drawLine(
      Offset(centerX - radius * 0.707, centerY - radius * 0.707),
      Offset(
        centerX - (radius + rayLength) * 0.707,
        centerY - (radius + rayLength) * 0.707,
      ),
      paint,
    );
    // Left ray (180°)
    canvas.drawLine(
      Offset(centerX - radius, centerY),
      Offset(centerX - radius - rayLength, centerY),
      paint,
    );

    paint.style = PaintingStyle.fill;

    // Main cloud
    paint.color = Color(0xFF42A5F5); // Blue cloud

    // Cloud main body
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.15,
          size.height * 0.35,
          size.width * 0.7,
          size.height * 0.25,
        ),
        Radius.circular(size.width * 0.125),
      ),
      paint,
    );

    // Cloud bumps (circles)
    // Left bump
    canvas.drawCircle(
      Offset(size.width * 0.25, size.height * 0.4),
      size.width * 0.08,
      paint,
    );

    // Left-center bump
    canvas.drawCircle(
      Offset(size.width * 0.38, size.height * 0.35),
      size.width * 0.095,
      paint,
    );

    // Center bump (highest)
    canvas.drawCircle(
      Offset(size.width * 0.52, size.height * 0.32),
      size.width * 0.11,
      paint,
    );

    // Right-center bump
    canvas.drawCircle(
      Offset(size.width * 0.66, size.height * 0.35),
      size.width * 0.095,
      paint,
    );

    // Right bump
    canvas.drawCircle(
      Offset(size.width * 0.75, size.height * 0.4),
      size.width * 0.075,
      paint,
    );

    // Rain drops
    paint.color = Color(0xFF81D4FA); // Light blue rain drops

    _drawRainDrop(canvas, paint, size, 0.35, 0.7, size.width * 0.025);
    _drawRainDrop(canvas, paint, size, 0.45, 0.75, size.width * 0.03);
    _drawRainDrop(canvas, paint, size, 0.55, 0.72, size.width * 0.028);
    _drawRainDrop(canvas, paint, size, 0.65, 0.76, size.width * 0.025);
  }

  void _drawRainDrop(
    Canvas canvas,
    Paint paint,
    Size size,
    double xRatio,
    double yRatio,
    double radius,
  ) {
    final center = Offset(size.width * xRatio, size.height * yRatio);

    // Draw teardrop shape
    final path = Path();

    // Start from bottom point
    path.moveTo(center.dx, center.dy + radius);

    // Left curve
    path.quadraticBezierTo(
      center.dx - radius,
      center.dy,
      center.dx,
      center.dy - radius * 0.8,
    );

    // Right curve
    path.quadraticBezierTo(
      center.dx + radius,
      center.dy,
      center.dx,
      center.dy + radius,
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
