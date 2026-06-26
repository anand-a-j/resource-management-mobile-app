import 'package:flutter/material.dart';

import '../constants/app_constants.dart';
import '../extension/common.dart';

class ErrorStateView extends StatelessWidget {
  const ErrorStateView({super.key, required this.title, required this.onTap});

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppConsts.pSide),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(Icons.error_outline, size: 64, color: context.error),
            const SizedBox(height: 12),
            Text(title, textAlign: TextAlign.center),
            const SizedBox(height: 20),
            InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(50),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: context.error,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Text(
                  "Retry",
                  style: context.bodyMedium?.copyWith(
                    color: context.onPrimary,
                    fontWeight: FontWeight.w600
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
