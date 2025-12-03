import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:matrimony/login_page.dart';
import 'package:matrimony/user_list.dart';

/// The two phases of our splash screen.
enum SplashPhase { typewriter, erase }

/// The splash screen widget.
class MySplashScreen extends StatefulWidget {
  const MySplashScreen({super.key});
  @override
  State<MySplashScreen> createState() => _MySplashScreenState();
}

class _MySplashScreenState extends State<MySplashScreen>
    with TickerProviderStateMixin {
  // --- Theme Colors - Consistent with other pages ---
  static const Color primaryColor = Color(0xFFe9311e);
  static const Color secondaryColor = Color(0xFF32231c);
  static const Color accentColor = Color(0xFFea154f);
  static const Color darkAccentColor = Color(0xFF8c1f36);
  static const Color textColor = Colors.white;
  static const Color fadedTextColor = Colors.white70;
  static const Color goldenColor = Color(0xFFFFD700); // Using specified golden color
  static const Color darkTextColor = Color(0xFF32231c);

  // --- Text for Splash ---
  final String fullText = "Destiny Union";
  String displayedText = "";
  int currentIndex = 0;
  Timer? typewriterTimer;

  // --- Phase control ---
  SplashPhase phase = SplashPhase.typewriter;

  // --- Controllers for Phase 2 (Erasure + Heart Fill + Water Wave) ---
  late AnimationController eraseController;
  late AnimationController heartFillController;
  late Animation<double> heartFillAnimation; // 0.0 to 1.0 (fill percent)
  late AnimationController waveController;
  late Animation<double> waveAnimation; // for horizontal wave motion

  @override
  void initState() {
    super.initState();

    // Phase 1: Start typewriter animation.
    typewriterTimer =
        Timer.periodic(const Duration(milliseconds: 200), (timer) {
          setState(() {
            currentIndex++;
            if (currentIndex <= fullText.length) {
              displayedText = fullText.substring(0, currentIndex);
            } else {
              // Typewriter complete.
              typewriterTimer?.cancel();
              // Wait a moment then switch to Phase 2.
              Future.delayed(const Duration(seconds: 1), () {
                startErasePhase();
              });
            }
          });
        });

    // Prepare controllers for Phase 2.
    eraseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )
      ..addListener(() {
        setState(() {}); // refresh to update text erasure.
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          // When erasure finishes, navigate to HomeScreen after a short delay.
          Future.delayed(const Duration(seconds: 1), () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => LoginPage()),
            );
          });
        }
      });

    heartFillController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    heartFillAnimation =
        Tween<double>(begin: 0.0, end: 1.0).animate(heartFillController);

    waveController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    waveAnimation =
        Tween<double>(begin: 0.0, end: 2 * pi).animate(waveController);

    // We'll start the wave animation when Phase 2 starts.
  }

  void startErasePhase() {
    setState(() {
      phase = SplashPhase.erase;
    });
    // Start the erasure and heart fill animations. - NO CHANGE TO ANIMATIONS
    eraseController.forward();
    heartFillController.forward();
    waveController.repeat();
  }

  @override
  void dispose() {
    typewriterTimer?.cancel();
    eraseController.dispose();
    heartFillController.dispose();
    waveController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Replace the solid background with a subtle gradient for vibrancy.
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              secondaryColor,
              Colors.black,
            ],
          ),
        ),
        child: Stack(
          children: [
            // Optional: Rose petals - Themed to subtle accent color.
            RosePetalsWidget(petalColor: goldenColor.withOpacity(0.4)),
            // Center: the heart (always behind the text).
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 250,
                    height: 250,
                    child: HeartFillWidget(
                      heartFillPercent: phase == SplashPhase.erase
                          ? heartFillAnimation.value
                          : 0.0,
                      wavePhase: phase == SplashPhase.erase
                          ? waveAnimation.value
                          : 0.0,
                      // Use a fully opaque golden color for a vibrant heart fill.
                      heartColorLight: goldenColor,
                      heartColorDark: accentColor,
                    ),
                  ),
                  const SizedBox(height: 20),
                  phase == SplashPhase.erase
                      ? ErasingTextWidget(
                    text: fullText,
                    eraseValue: eraseController.value,
                    // Pass a base style; the widget now applies a gradient.
                    textStyle: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                      // The text color is set to white as it will be masked by the gradient.
                      color: Colors.white,
                      shadows: [
                        Shadow(
                            blurRadius: 2,
                            color: darkTextColor,
                            offset: Offset(1, 1))
                      ],
                    ),
                  )
                      : // Use ShaderMask to apply a vibrant gradient to the typewriter text.
                  ShaderMask(
                    shaderCallback: (bounds) => LinearGradient(
                      colors: [accentColor, goldenColor],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ).createShader(bounds),
                    blendMode: BlendMode.srcIn,
                    child: Text(
                      displayedText,
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                              blurRadius: 2,
                              color: darkTextColor,
                              offset: Offset(1, 1))
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Center: the text "Destiny Union" always in front.

          ],
        ),
      ),
    );
  }
}

/// A widget that draws the heart outline and, when in Phase 2, fills it
/// with a water–wave effect.
class HeartFillWidget extends StatelessWidget {
  final double heartFillPercent; // 0.0 (empty) to 1.0 (fully filled)
  final double wavePhase; // wave phase motion
  final Color heartColorLight;
  final Color heartColorDark;
  const HeartFillWidget({
    super.key,
    required this.heartFillPercent,
    required this.wavePhase,
    required this.heartColorLight,
    required this.heartColorDark,
  });
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Heart outline (always visible).
        CustomPaint(
          size: const Size(250, 250),
          painter: HeartOutlinePainter(outlineColor: Color(0xFFFFD700)),
        ),
        // Water–wave fill inside the heart.
        ClipPath(
          clipper: HeartClipper(),
          child: AnimatedBuilder(
            animation: Listenable.merge([]),
            builder: (context, child) {
              return ClipPath(
                clipper: WaterWaveClipper(
                  fillPercent: heartFillPercent,
                  wavePhase: wavePhase,
                ),
                child: Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [heartColorLight, heartColorDark],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

/// A custom clipper that returns a heart shape.
class HeartClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Path path = Path();
    double width = size.width;
    double height = size.height;
    path.moveTo(width / 2, height * 0.8);
    path.cubicTo(width * 1.2, height * 0.4, width * 0.8, -height * 0.2,
        width / 2, height * 0.2);
    path.cubicTo(width * 0.2, -height * 0.2, -width * 0.2, height * 0.4,
        width / 2, height * 0.8);
    return path;
  }
  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

/// A custom clipper that creates a water–wave–shaped clipping
/// effect inside the heart. It “raises” from the bottom as fillPercent increases.
class WaterWaveClipper extends CustomClipper<Path> {
  final double fillPercent; // 0.0 to 1.0
  final double wavePhase;
  const WaterWaveClipper({
    required this.fillPercent,
    required this.wavePhase,
  });
  @override
  Path getClip(Size size) {
    final Path path = Path();
    const double waveAmplitude = 5.0;
    final double baseHeight = size.height * (1 - fillPercent);
    path.moveTo(0, size.height);
    path.lineTo(0, baseHeight);
    for (double x = 0; x <= size.width; x++) {
      double y = baseHeight +
          waveAmplitude * sin((2 * pi / size.width) * x + wavePhase);
      path.lineTo(x, y);
    }
    path.lineTo(size.width, size.height);
    path.close();
    return path;
  }
  @override
  bool shouldReclip(WaterWaveClipper oldClipper) =>
      oldClipper.fillPercent != fillPercent ||
          oldClipper.wavePhase != wavePhase;
}

/// A painter that draws the heart outline in golden color.
class HeartOutlinePainter extends CustomPainter {
  final Color outlineColor;
  HeartOutlinePainter({required this.outlineColor});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = outlineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0;
    final Path path = HeartClipper().getClip(size);
    canvas.drawPath(path, paint);
  }
  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

/// A widget that erases the text from right to left by clipping its width.
class ErasingTextWidget extends StatelessWidget {
  final String text;
  final double eraseValue; // 0.0 (full text) to 1.0 (no text)
  final TextStyle textStyle;
  const ErasingTextWidget({
    super.key,
    required this.text,
    required this.eraseValue,
    required this.textStyle,
  });
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      return ClipRect(
        clipper: TextEraseClipper(
            eraseValue: eraseValue, maxWidth: constraints.maxWidth),
        // Wrap the text with a ShaderMask to apply a vibrant gradient.
        child: ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            colors: [Color(0xFFea154f), Color(0xFFFFD700)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ).createShader(bounds),
          blendMode: BlendMode.srcIn,
          child: Text(
            text,
            style: textStyle,
          ),
        ),
      );
    });
  }
}

/// A custom clipper that clips a rectangle from left up to a fraction of the width.
class TextEraseClipper extends CustomClipper<Rect> {
  final double eraseValue; // 0.0 to 1.0
  final double maxWidth;
  const TextEraseClipper({required this.eraseValue, required this.maxWidth});
  @override
  Rect getClip(Size size) {
    double visibleWidth = maxWidth * (1 - eraseValue);
    return Rect.fromLTWH(0, 0, visibleWidth, size.height);
  }
  @override
  bool shouldReclip(TextEraseClipper oldClipper) =>
      oldClipper.eraseValue != eraseValue;
}

/// A simple widget that animates falling rose petals from the top corners.
class RosePetalsWidget extends StatefulWidget {
  final Color petalColor;
  const RosePetalsWidget({super.key, required this.petalColor});
  @override
  _RosePetalsWidgetState createState() => _RosePetalsWidgetState();
}

class _RosePetalsWidgetState extends State<RosePetalsWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _petalController;
  late Animation<double> _petalAnimation;
  @override
  void initState() {
    super.initState();
    _petalController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );
    _petalAnimation = Tween<double>(begin: -50, end: 0).animate(
      CurvedAnimation(parent: _petalController, curve: Curves.easeIn),
    );
    _petalController.repeat();
  }
  @override
  void dispose() {
    _petalController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _petalController,
      builder: (context, child) {
        return Stack(
          children: [
            Positioned(
              top: _petalAnimation.value,
              left: 0,
              child: Icon(
                Icons.local_florist,
                size: 20, // Increased size for a more elegant look.
                color: widget.petalColor,
              ),
            ),
            Positioned(
              top: _petalAnimation.value,
              right: 0,
              child: Icon(
                Icons.local_florist,
                size: 20,
                color: widget.petalColor,
              ),
            ),
          ],
        );
      },
    );
  }
}
