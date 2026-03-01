import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'enums/dialog_type.dart';
import 'models/dialog_config.dart';
import 'widgets/base_dialog.dart';
import 'widgets/loading_dialog.dart';

/// The central controller to build and deploy dynamic dialogs.
class DialogBuilder {
  static DialogBuilder? _instance;

  DialogBuilder._();

  /// Gets the singleton instance of DialogBuilder.
  static DialogBuilder get instance {
    _instance ??= DialogBuilder._();
    return _instance!;
  }

  /// Displays the dialog based on the provided [type] and [config].
  void show({
    required BuildContext context,
    required DialogType type,
    required DialogConfig config,
  }) {
    showDialog(
      context: context,
      barrierDismissible: config.isDismissible,
      builder: (BuildContext dialogContext) {
        if (type == DialogType.loading) {
          return PopScope(
            canPop: config.isDismissible,
            child: LoadingDialog(config: config),
          );
        }
        return _buildDialogContent(type, config);
      },
    );
  }

  Widget _buildDialogContent(DialogType type, DialogConfig config) {
    IconData icon;
    Color color;

    switch (type) {
      case DialogType.success:
        icon = IconlyLight.tick_square;
        color = Colors.green.shade600;
        break;
      case DialogType.error:
        icon = IconlyLight.danger;
        color = Colors.red.shade600;
        break;
      case DialogType.warning:
        icon = IconlyLight.danger;
        color = Colors.orange.shade600;
        break;
      case DialogType.info:
      case DialogType.confirmation:
        icon = IconlyLight.info_square;
        color = Colors.blue.shade600;
        break;
      case DialogType.loading:
        throw UnimplementedError("Loading type handled separately.");
    }

    return BaseDialog(icon: icon, color: color, config: config);
  }

  /// Hides the currently visible dialog if any.
  void hide(BuildContext context) {
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }
}
