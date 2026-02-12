import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pn_fl_foody_user/global/utils/app_colors.dart';

class MainErrorWidget extends StatelessWidget {
  const MainErrorWidget({
    super.key,
    required this.error,
    this.onTryAgainTap,
    this.height,
    this.tryAgainTitle,
  });

  final String error;
  final VoidCallback? onTryAgainTap;
  final double? height;
  final String? tryAgainTitle;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (height != null) SizedBox(height: height),
          SizedBox(
              width: MediaQuery.sizeOf(context).width - 60,
              child: Text(error, textAlign: TextAlign.center)),
          if (onTryAgainTap != null) const SizedBox(height: 10),
          if (onTryAgainTap != null)
            InkWell(
              onTap: onTryAgainTap,
              child: Text(
                tryAgainTitle ?? "try_again".tr(),
                style: const TextStyle(
                  color: AppColors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )
        ],
      ),
    );
  }
}
