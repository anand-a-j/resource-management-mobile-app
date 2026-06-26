import 'package:ewire_store/core/extension/common.dart';
import 'package:flutter/material.dart';

import '../constants/app_constants.dart';

class CustomDialog {
static Future<void> confirmationDialog({
    required BuildContext context,
    required String title,
    required String subTitle,
    required String cancelTitle,
    required String submitTitle,
    required VoidCallback? cancelOnTap,
    required VoidCallback? submitOnTap,
    bool isLoading = false,
    bool isWarning = false,
  }) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      useSafeArea: true,
      builder: (dialogContext) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConsts.rSmall),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title.isNotEmpty) ...[
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: context.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                ],

                Text(
                  subTitle,
                  textAlign: TextAlign.center,
                  style: context.bodyMedium?.copyWith(
                    color: context.secondaryContainer,
                  ),
                ),

                const SizedBox(height: 24),

                Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        onTap: cancelOnTap,
                        child: Container(
                          height: 48,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: context.secondaryContainer,
                            ),
                          ),
                          child: Center(
                            child: Text(cancelTitle, style: context.bodyLarge),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: GestureDetector(
                        onTap: submitOnTap,
                        child: Container(
                          height: 48,
                          decoration: BoxDecoration(
                            color: isWarning ? context.error : context.primary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Center(
                            child: isLoading
                                ? SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: context.onPrimary,
                                    ),
                                  )
                                : Text(
                                    submitTitle,
                                    style: context.bodyLarge?.copyWith(
                                      color: context.onPrimary,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
