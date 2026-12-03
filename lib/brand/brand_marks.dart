import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/tokens.dart';

class DigiaMark extends StatelessWidget {
  const DigiaMark({super.key, required this.size, this.color = Colors.white});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/brand/digia_mark.svg',
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      semanticsLabel: 'Digia',
    );
  }
}

class FlutterMark extends StatelessWidget {
  const FlutterMark({super.key, required this.size});

  /// Height of the mark. Width follows the logo's 256:317 ratio.
  final double size;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/brand/flutter_mark.svg',
      height: size,
      width: size * 256 / 317,
      semanticsLabel: 'Flutter',
    );
  }
}

/// The "Digia x Flutter" lockup: both marks with their names, joined by a ×.
class BrandLockup extends StatelessWidget {
  const BrandLockup({super.key, this.markSize = 28, this.onDark = false});

  final double markSize;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final ink = onDark ? Colors.white : AppColors.ink;
    final word = TextStyle(
      fontSize: markSize * 0.72,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.4,
      color: ink,
      height: 1,
    );
    return Semantics(
      label: 'Digia x Flutter',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          DigiaMark(
            size: markSize,
            color: onDark ? Colors.white : AppColors.digia,
          ),
          SizedBox(width: markSize * 0.3),
          Text('Digia', style: word),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: markSize * 0.45),
            child: Text(
              '×',
              style: word.copyWith(
                fontWeight: FontWeight.w400,
                color: ink.withValues(alpha: 0.45),
              ),
            ),
          ),
          FlutterMark(size: markSize),
          SizedBox(width: markSize * 0.3),
          Text('Flutter', style: word),
        ],
      ),
    );
  }
}
