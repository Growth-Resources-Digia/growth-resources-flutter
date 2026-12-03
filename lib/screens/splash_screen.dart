import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../brand/brand_marks.dart';
import '../campaigns/campaign_catalog.dart';
import '../theme/tokens.dart';
import 'catalog_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  static const _hold = Duration(milliseconds: 900);
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    _precacheStories();
    _run();
  }

  void _precacheStories() {
    for (final campaign in CampaignCatalog.all) {
      for (final slide in campaign.story.slides) {
        precacheImage(AssetImage(slide.asset), context);
      }
    }
  }

  Future<void> _run() async {
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    if (reduceMotion) {
      _controller.value = 1;
    } else {
      await _controller.forward();
    }
    await Future<void>.delayed(_hold);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: AppDurations.slow,
        pageBuilder: (_, __, ___) => const CatalogScreen(),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
          child: child,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Animation<double> _interval(double begin, double end) => CurvedAnimation(
    parent: _controller,
    curve: Interval(begin, end, curve: Curves.easeOutCubic),
  );

  @override
  Widget build(BuildContext context) {
    final marks = _interval(0, 0.55);
    final cross = _interval(0.25, 0.65);
    final title = _interval(0.4, 0.8);
    final caption = _interval(0.6, 1);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.night,
        body: Stack(
          fit: StackFit.expand,
          children: [
            const _Backdrop(),
            Center(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) => Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _slideIn(
                          marks,
                          dx: -24,
                          child: const DigiaMark(size: 64),
                        ),
                        Opacity(
                          opacity: cross.value,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 22),
                            child: Text(
                              '×',
                              style: TextStyle(
                                fontSize: 34,
                                fontWeight: FontWeight.w400,
                                color: Colors.white.withValues(alpha: 0.5),
                              ),
                            ),
                          ),
                        ),
                        _slideIn(
                          marks,
                          dx: 24,
                          child: const FlutterMark(size: 64),
                        ),
                      ],
                    ),
                    const SizedBox(height: 36),
                    _slideIn(
                      title,
                      dy: 10,
                      child: const Text(
                        'Digia x Flutter',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.8,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    _slideIn(
                      caption,
                      dy: 10,
                      child: Text(
                        'One campaign, built natively and with Digia',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withValues(alpha: 0.64),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _slideIn(
    Animation<double> t, {
    double dx = 0,
    double dy = 0,
    required Widget child,
  }) {
    return Opacity(
      opacity: t.value,
      child: Transform.translate(
        offset: Offset(dx * (1 - t.value), dy * (1 - t.value)),
        child: child,
      ),
    );
  }
}

class _Backdrop extends StatelessWidget {
  const _Backdrop();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(-1.1, -1.1),
          radius: 1.5,
          colors: [Color(0xFF3A36D9), Color(0xFF1A1870), AppColors.night],
          stops: [0, 0.4, 1],
        ),
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(1.2, 1.1),
            radius: 0.9,
            colors: [Color(0x5547C5FB), Color(0x0047C5FB)],
          ),
        ),
      ),
    );
  }
}
