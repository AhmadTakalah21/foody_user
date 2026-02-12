import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AuthImage extends StatelessWidget {
  const AuthImage({super.key});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      "assets/images/auth.svg",
      width: 200,
      height: 200,
    );
  }
}
