import 'package:flutter/material.dart';
import 'responsive_util.dart';

class ResponsiveDialog {
  static Future<T?> show<T>({
    required BuildContext context,
    required Widget child,
  }) {
    final width = MediaQuery.of(context).size.width;

    return showDialog<T>(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return Dialog(
          insetPadding: EdgeInsets.symmetric(
            horizontal: width < 768 ? 16 : 80,
            vertical: 24,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: _getMaxWidth(context),
              maxHeight: MediaQuery.of(context).size.height * 0.9,
            ),
            child: child,
          ),
        );
      },
    );
  }

  static double _getMaxWidth(BuildContext context) {
    if (ResponsiveUtil.isDesktop(context)) return 900;
    if (ResponsiveUtil.isTablet(context)) return 700;
    return double.infinity;
  }
}