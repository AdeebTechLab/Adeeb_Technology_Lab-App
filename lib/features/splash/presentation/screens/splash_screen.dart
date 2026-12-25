import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/constants/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _logoController;
  late final AnimationController _adeebController;
  late final AnimationController _techLabController;
  late final AnimationController _subtitleController;
  late final AnimationController _zoomController;

  late final Animation<double> _logoScale;
  late final Animation<double> _logoOpacity;

  late final Animation<double> _adeebOpacity;
  late final Animation<Offset> _adeebSlide;

  late final Animation<double> _techLabOpacity;
  late final Animation<Offset> _techLabSlide;

  late final Animation<double> _subtitleOpacity;

  late final Animation<double> _zoomScale;

  String _line1 = '';
  String _line2 = '';
  static const String _fullLine1 = 'Digital Tech Expert';
  static const String _fullLine2 = 'Software House';
  int _charIndex = 0;
  bool _isLine1Done = false;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _logoScale = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _logoController, curve: Curves.elasticOut),
    );
    _logoOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );

    _adeebController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _adeebOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _adeebController, curve: Curves.easeOut),
    );
    _adeebSlide = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _adeebController, curve: Curves.easeOutCubic),
    );

    _techLabController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _techLabOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _techLabController, curve: Curves.easeOut),
    );
    _techLabSlide = Tween<Offset>(
      begin: const Offset(1.0, 0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _techLabController, curve: Curves.easeOutCubic),
    );

    _subtitleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );
    _subtitleOpacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _subtitleController,
        curve: const Interval(0.0, 0.05, curve: Curves.easeOut),
      ),
    );

    _zoomController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5500),
    );
    _zoomScale = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _zoomController, curve: Curves.easeInOut),
    );

    _startAnimations();
  }

  Future<void> _startAnimations() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _logoController.forward();

    await Future.delayed(const Duration(milliseconds: 500));
    _adeebController.forward();

    await Future.delayed(const Duration(milliseconds: 150));
    _techLabController.forward();

    await Future.delayed(const Duration(milliseconds: 300));
    _startTypingEffect();
    _zoomController.forward();

    await Future.delayed(const Duration(milliseconds: 2500));
    if (mounted) {
      _zoomController.forward();
    }

    await Future.delayed(const Duration(milliseconds: 1800));
    if (mounted) {
      context.go('/home');
    }
  }

  void _startTypingEffect() {
    _subtitleController.forward();
    Future.doWhile(() async {
      await Future.delayed(const Duration(milliseconds: 55));
      if (!mounted) return false;

      if (!_isLine1Done) {
        if (_charIndex < _fullLine1.length) {
          setState(() {
            _charIndex++;
            _line1 = _fullLine1.substring(0, _charIndex);
          });
          return true;
        } else {
          _isLine1Done = true;
          _charIndex = 0;
          await Future.delayed(const Duration(milliseconds: 200));
          return true;
        }
      } else {
        if (_charIndex < _fullLine2.length) {
          setState(() {
            _charIndex++;
            _line2 = _fullLine2.substring(0, _charIndex);
          });
          return true;
        }
        return false;
      }
    });
  }

  @override
  void dispose() {
    _logoController.dispose();
    _adeebController.dispose();
    _techLabController.dispose();
    _subtitleController.dispose();
    _zoomController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF222D38),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedBuilder(
              animation: _logoController,
              builder: (context, child) {
                return Opacity(
                  opacity: _logoOpacity.value,
                  child: Transform.scale(
                    scale: _logoScale.value,
                    child: child,
                  ),
                );
              },
              child: AnimatedBuilder(
                animation: _zoomController,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _zoomController.isAnimating ? _zoomScale.value : 1.0,
                    child: child,
                  );
                },
                child: _buildLogo(),
              ),
            ),

            const SizedBox(height: 32),

            _buildTitle(),

            const SizedBox(height: 16),

            AnimatedBuilder(
              animation: _subtitleController,
              builder: (context, child) {
                return Opacity(
                  opacity: _subtitleOpacity.value,
                  child: child,
                );
              },
              child: _buildTypingSubtitle(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return SizedBox(
      width: 160,
      height: 160,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.primary.withValues(alpha: 0.10),
                  AppColors.primary.withValues(alpha: 0.03),
                  Colors.transparent,
                ],
              ),
            ),
          ),

          Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.primary.withValues(alpha: 0.12),
                  AppColors.primary.withValues(alpha: 0.04),
                ],
              ),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.5),
                width: 2.0,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.25),
                  blurRadius: 30,
                  spreadRadius: 5,
                ),
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.10),
                  blurRadius: 60,
                  spreadRadius: 10,
                ),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/images/app_logo.webp',
                width: 136,
                height: 136,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Icon(
                  Icons.code_rounded,
                  size: 50,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedBuilder(
            animation: _adeebController,
            builder: (context, child) {
              return Opacity(
                opacity: _adeebOpacity.value,
                child: SlideTransition(
                  position: _adeebSlide,
                  child: child,
                ),
              );
            },
            child: Text(
              'ADEEB',
              style: GoogleFonts.orbitron(
                fontSize: 28,
                fontWeight: FontWeight.w900,
                letterSpacing: 3,
                height: 1.0,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 4),
          AnimatedBuilder(
            animation: _techLabController,
            builder: (context, child) {
              return Opacity(
                opacity: _techLabOpacity.value,
                child: SlideTransition(
                  position: _techLabSlide,
                  child: child,
                ),
              );
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                ShaderMask(
                  shaderCallback: (bounds) {
                    return const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFF80DFFF),
                        Color(0xFF42C8FF),
                        Color(0xFF1EAEFF),
                      ],
                      stops: [0.0, 0.5, 1.0],
                    ).createShader(bounds);
                  },
                  blendMode: BlendMode.srcIn,
                  child: Text(
                    'TECH',
                    style: GoogleFonts.orbitron(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 3,
                      height: 1.0,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  'LAB',
                  style: GoogleFonts.orbitron(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 3,
                    height: 1.0,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTypingSubtitle() {
    const orangeColor = Color(0xFFFF8E01);
    final cursorColor = AppColors.primary;

    return SizedBox(
      height: 44,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  _line1,
                  style: TextStyle(
                    color: orangeColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 1,
                  ),
                ),
                if (!_isLine1Done)
                  Container(
                    width: 1,
                    height: 14,
                    margin: const EdgeInsets.only(left: 2),
                    color: cursorColor,
                  ),
              ],
            ),
          ),
          SizedBox(
            height: 20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  _line2,
                  style: TextStyle(
                    color: orangeColor,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 0.5,
                  ),
                ),
                if (_isLine1Done && _charIndex < _fullLine2.length)
                  Container(
                    width: 1,
                    height: 12,
                    margin: const EdgeInsets.only(left: 2),
                    color: cursorColor,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
