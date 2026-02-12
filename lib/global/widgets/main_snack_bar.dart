import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:pn_fl_foody_user/global/utils/app_colors.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

abstract class MainSnackBar {
  static final _overlayEntries = <OverlayEntry>[];

  static void _showCustomToast({
    required BuildContext context,
    required String messageKey,
    required Color backgroundColor,
    required IconData icon,
    Duration duration = const Duration(seconds: 2),
    TextStyle? textStyle,
  }) {
    final overlay = Overlay.of(context);
    if (overlay == null) return;

    final translatedMessage = messageKey.tr();

    final entry = OverlayEntry(
      builder: (context) => Positioned(
        top: 50,
        left: 20,
        right: 20,
        child: Material(
          color: Colors.transparent,
          child: AnimatedOpacity(
            opacity: 1.0,
            duration: const Duration(milliseconds: 300),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  )
                ],
              ),
              child: Row(
                children: [
                  Icon(icon, color: Colors.white),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      translatedMessage,
                      style: textStyle ?? const TextStyle(color: Colors.white),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    // إزالة الرسائل السابقة
    _overlayEntries.forEach((e) => e.remove());
    _overlayEntries.clear();

    overlay.insert(entry);
    _overlayEntries.add(entry);

    Future.delayed(duration, () {
      if (entry.mounted) {
        entry.remove();
        _overlayEntries.remove(entry);
      }
    });

  }

  static void showSuccessMessage(BuildContext context, String messageKey) {
    _showCustomToast(
      context: context,
      messageKey: messageKey,
      backgroundColor: AppColors.green,
      icon: Icons.check_circle_outline,
    );
  }

  static void showErrorMessage(BuildContext context, String messageKey) {
    _showCustomToast(
      context: context,
      messageKey: messageKey,
      backgroundColor: AppColors.red,
      icon: Icons.error_outline,
    );
  }

  static void showAttentionMessage(BuildContext context, String messageKey) {
    _showCustomToast(
      context: context,
      messageKey: messageKey,
      backgroundColor: Colors.black87,
      icon: Icons.info_outline,
      textStyle: semibold16White,
    );
  }
}
