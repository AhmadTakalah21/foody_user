import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pn_fl_foody_user/global/widgets/logo_loading_indicator.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key, required this.initialRoute});

  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    return SplashScreen(initialRoute: initialRoute);
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key, required this.initialRoute});

  final String initialRoute;

  @override
  State<SplashScreen> createState() => _Splashfeaturestate();
}

class _Splashfeaturestate extends State<SplashScreen> {
  @override
  void initState() {
    Timer(const Duration(seconds: 3), () {
      Navigator.pushNamed(context, widget.initialRoute);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return AnnotatedRegion(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: primaryColor,
        body: SizedBox(
          height: size.height,
          width: size.width,
          child: Stack(
            children: [
              bgImage(size),
              const LogoLoadingIndicator(size: 200)
            ],
          ),
        ),
      ),
    );
  }

  Widget bgImage(Size size) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Image.asset(
          "assets/splash/topImage.png",
          fit: BoxFit.cover,
          width: double.maxFinite,
          height: size.height * 0.3,
          alignment: Alignment.bottomCenter,
          opacity: const AlwaysStoppedAnimation(0.2),
        ),
        Transform.flip(
          flipX: true,
          flipY: true,
          child: Image.asset(
            "assets/splash/topImage.png",
            fit: BoxFit.cover,
            width: double.maxFinite,
            height: size.height * 0.3,
            alignment: Alignment.bottomCenter,
            opacity: const AlwaysStoppedAnimation(0.2),
          ),
        ),
      ],
    );
  }
}
