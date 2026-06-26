import 'package:ewire_store/core/extension/common.dart';
import 'package:flutter/material.dart';

class EmptyStateView extends StatelessWidget {
  const EmptyStateView({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.shopping_bag_outlined, size: 64, color: context.primary),
          const SizedBox(height: 12),
          Text(title, textAlign: TextAlign.center, style: context.bodyMedium),
        ],
      ),
    );
  }
}
