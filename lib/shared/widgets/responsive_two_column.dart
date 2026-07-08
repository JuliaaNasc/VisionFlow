import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';

/// Duas colunas lado a lado em telas largas; empilhadas verticalmente em
/// telas estreitas — sem usar [Expanded] no modo vertical, já que o
/// Dashboard vive dentro de uma sliver de altura não limitada.
class ResponsiveTwoColumn extends StatelessWidget {
  final bool isWide;
  final Widget first;
  final Widget second;
  final int firstFlex;
  final int secondFlex;

  const ResponsiveTwoColumn({
    super.key,
    required this.isWide,
    required this.first,
    required this.second,
    this.firstFlex = 1,
    this.secondFlex = 1,
  });

  @override
  Widget build(BuildContext context) {
    if (isWide) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: firstFlex, child: first),
          const SizedBox(width: AppSpacing.lg),
          Expanded(flex: secondFlex, child: second),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        first,
        const SizedBox(height: AppSpacing.lg),
        second,
      ],
    );
  }
}
