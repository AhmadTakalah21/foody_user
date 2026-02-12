import 'package:flutter/material.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

class LogoLoadingIndicator extends StatefulWidget {
  const LogoLoadingIndicator({super.key, this.size});

  final double? size;

  @override
  State<LogoLoadingIndicator> createState() => _LogoLoadingIndicatorState();
}

class _LogoLoadingIndicatorState extends State<LogoLoadingIndicator>
    with SingleTickerProviderStateMixin {
  bool animate = true;
  late AnimationController controller;
  late Animation<double> scaleAnimation;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);

    scaleAnimation = Tween<double>(begin: 0.9, end: 1.1).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size ?? 150;
    return ScaleTransition(
      scale: scaleAnimation,
      child: FadeTransition(
        opacity: controller,
        child: Center(
          child: ListView(
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.zero,
            children: [
              Center(
                child: Container(
                  width: size,
                  height: size,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: primaryColor,
                    image: DecorationImage(
                      image: AssetImage("assets/splash/ring.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Container(
                    width: size / 2,
                    height: size / 2,
                    padding: const EdgeInsets.all(fixPadding / 2),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: whiteColor,
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: whiteColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: primaryColor, width: 1.2),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        "Foody",
                        style: TextStyle(
                          color: primaryColor,
                          fontSize: size / 10,
                          fontWeight: FontWeight.w400,
                          fontFamily: 'LilyScriptOne',
                        ),
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
