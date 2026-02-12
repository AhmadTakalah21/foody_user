import 'package:flutter/material.dart';

class FakeSpaceForRefresh extends StatelessWidget {
  const FakeSpaceForRefresh({
    super.key,
    required this.length,
    required this.limit,
    this.itemHeight,
  });

  final int length;
  final int limit;
  final double? itemHeight;

  @override
  Widget build(BuildContext context) {
    if (length < limit) {
      return SizedBox(height: (limit - length) * (itemHeight ?? 90));
    } else {
      return const SizedBox.shrink();
    }
  }
}
