import 'package:flutter/material.dart';

extension ColorHelper on BuildContext {
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  Color get primary => colorScheme.primary;
  Color get onPrimary => colorScheme.onPrimary;
  Color get primaryContainer => colorScheme.primaryContainer;
  Color get onPrimaryContainer => colorScheme.onPrimaryContainer;

  Color get primaryFixed => colorScheme.primaryFixed;
  Color get onPrimaryFixed => colorScheme.onPrimaryFixed;
  Color get onPrimaryFixedVariant => colorScheme.onPrimaryFixedVariant;

  Color get secondary => colorScheme.secondary;
  Color get secondaryContainer => colorScheme.secondaryContainer;

  Color get secondaryFixed => colorScheme.secondaryFixed;

  Color get error => colorScheme.error;
  Color get errorContainer => colorScheme.errorContainer;

  Color get onSurface => colorScheme.onSurface;
}

