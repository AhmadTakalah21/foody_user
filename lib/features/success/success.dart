import 'package:flutter/material.dart';
import 'package:pn_fl_foody_user/features/bottom_bar.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

class SuccessView extends StatelessWidget {
  const SuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return const SuccessScreen();
  }
}

class SuccessScreen extends StatefulWidget {
  const SuccessScreen({super.key});

  @override
  State<SuccessScreen> createState() => _Successfeaturestate();
}

class _Successfeaturestate extends State<SuccessScreen> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) =>
          Navigator.pushNamedAndRemoveUntil(
              context, '/bottomBar', (route) => false),
      child: Scaffold(
        body: Center(
          child: ListView(
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(fixPadding * 2.0),
            children: [
              successContent(size),
              heightSpace,
              heightSpace,
              height5Space,
              backToMyOrders(context),
              heightSpace,
              height5Space,
              backToHomeButton(context)
            ],
          ),
        ),
      ),
    );
  }

  Widget successContent(Size size) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(
          child: Image.asset(
            "assets/success/payment-success.png",
            height: size.height * 0.25,
            fit: BoxFit.cover,
          ),
        ),
        heightSpace,
        heightSpace,
        height5Space,
        const Text(
          "Payment Success",
          style: bold18Black,
          textAlign: TextAlign.center,
        ),
        heightSpace,
        const Text(
          "Your payment was successful.just wait to arrive at your location",
          style: semibold16Grey,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget backToHomeButton(BuildContext context) {
    return Center(
      child: InkWell(
        onTap: () {
          Navigator.pushNamedAndRemoveUntil(
              context, '/bottomBar', (route) => false);
        },
        child: const Text(
          "Back To Home",
          style: bold18Primary,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget backToMyOrders(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const BottomBar(index: 0)),
          (route) => false,
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
            horizontal: fixPadding * 2.0, vertical: fixPadding * 1.1),
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: primaryColor,
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: const Text(
          "My Orders",
          style: bold20White,
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}
