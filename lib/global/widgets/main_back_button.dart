import 'package:flutter/material.dart';
import 'package:pn_fl_foody_user/global/utils/utils.dart';

class MainBackButton extends StatelessWidget {
  const MainBackButton({super.key, required this.color});

  final String color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(
            size: 35,
            Icons.arrow_back,
            color: Utils.stringToColor(color),
          ),
        )
      ],
    );
  }
}
