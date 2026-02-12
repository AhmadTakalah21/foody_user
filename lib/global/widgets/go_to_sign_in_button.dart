// import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class GoToSignInButton extends StatelessWidget {
  const GoToSignInButton({super.key, required this.onSignInTap});

  final VoidCallback onSignInTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: onSignInTap,
          // child:  Text("not_have_account".tr()),
        ),
      ],
    );
  }
}
