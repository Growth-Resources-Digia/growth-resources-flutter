import 'package:flutter/material.dart';

import '../theme/tokens.dart';

/// Text where `backticked` parts render as inline code.
class CodeText extends StatelessWidget {
  const CodeText(this.source, {super.key, this.style});

  final String source;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final base = style ?? DefaultTextStyle.of(context).style;
    final code = base.copyWith(
      fontFamily: 'monospace',
      fontFamilyFallback: const ['Menlo', 'Roboto Mono', 'Courier'],
      fontSize: (base.fontSize ?? 14) * 0.92,
      fontWeight: FontWeight.w500,
      color: AppColors.digiaPressed,
      backgroundColor: AppColors.digiaTint,
    );
    final parts = source.split('`');
    return Text.rich(
      TextSpan(
        style: base,
        children: [
          for (final (i, part) in parts.indexed)
            if (part.isNotEmpty)
              TextSpan(
                text: i.isOdd ? ' $part ' : part,
                style: i.isOdd ? code : null,
              ),
        ],
      ),
    );
  }
}
