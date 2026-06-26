import 'package:ewire_store/core/extension/common.dart';
import 'package:flutter/material.dart';

import '../constants/app_constants.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  final bool isLoading;
  final EdgeInsetsGeometry? margin;
  final Key? buttonKey;

  const CustomButton({
    super.key,
    required this.title,
    this.onTap,
    this.isLoading = false,
    this.margin,
    this.buttonKey,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: AnimatedContainer(
        key: buttonKey,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        height: 47,
        width: double.infinity,
        margin: margin,
        decoration: BoxDecoration(
          color: context.primary,
          borderRadius: BorderRadius.circular(AppConsts.rSmall),
          border: Border.all(width: 1, color: context.primaryContainer),
        ),
        child: isLoading
            ? Center(
                child: SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: context.onPrimary,
                  ),
                ),
              )
            : Center(
                child: Text(
                  title,
                  style: context.bodyLarge?.copyWith(
                    color: context.onPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
      ),
    );
  }
}
