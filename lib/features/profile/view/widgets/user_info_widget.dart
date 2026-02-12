import 'package:flutter/material.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/material_symbols.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

class UserInfoWidget extends StatelessWidget {
  const UserInfoWidget({super.key, required this.onEditProfileTap});

  final Function() onEditProfileTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 50.0,
          width: 50.0,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.0),
            image: const DecorationImage(
              image: AssetImage("assets/profile/user-image.png"),
              fit: BoxFit.cover,
            ),
          ),
        ),
        widthSpace,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Perry Piterson",
                style: semibold16Black,
                overflow: TextOverflow.ellipsis,
              ),
              heightBox(3.0),
              const Text(
                "+91 9758462548",
                style: medium14Grey,
                overflow: TextOverflow.ellipsis,
              )
            ],
          ),
        ),
        widthSpace,
        GestureDetector(
          onTap: onEditProfileTap,
          child: Container(
            height: 30.0,
            width: 30.0,
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(5.0),
            ),
            alignment: Alignment.center,
            child: const Iconify(
              MaterialSymbols.edit_rounded,
              color: whiteColor,
              size: 20.0,
            ),
          ),
        )
      ],
    );
  }
}
