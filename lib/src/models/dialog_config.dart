import 'package:flutter/material.dart';

/// Configuration for the DialogBuilder
class DialogConfig {
  /// The main title of the dialog
  final String title;

  /// The description text of the dialog (not used for loading type)
  final String description;

  /// Primary action button text
  final String? primaryButtonText;

  /// Secondary action button text
  final String? secondaryButtonText;

  /// Action to trigger on primary button click
  final VoidCallback? onPrimaryAction;

  /// Action to trigger on secondary button click
  final VoidCallback? onSecondaryAction;

  /// Whether the dialog can be dismissed by tapping outside
  final bool isDismissible;

  /// Custom icon to override the default type icon
  final IconData? customIcon;

  /// Custom color to override the default type color
  final Color? customColor;

  /// Custom rounded corner radius for the dialog card
  final double borderRadius;

  const DialogConfig({
    required this.title,
    this.description = '',
    this.primaryButtonText,
    this.secondaryButtonText,
    this.onPrimaryAction,
    this.onSecondaryAction,
    this.isDismissible = true,
    this.customIcon,
    this.customColor,
    this.borderRadius = 24.0,
  });
}
