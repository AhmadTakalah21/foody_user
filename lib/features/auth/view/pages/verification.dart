import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';
import 'package:pn_fl_foody_user/features/auth/cubit/auth_cubit.dart';
import 'package:pn_fl_foody_user/global/widgets/main_snack_bar.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

abstract class VerificationViewCallBacks {
  void onCodeChanged(String code);
  void onVerifyTap(String? email);
}

class VerificationView extends StatelessWidget {
  const VerificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return const VerificationScreen();
  }
}

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _Verificationfeaturestate();
}

class _Verificationfeaturestate extends State<VerificationScreen>
    implements VerificationViewCallBacks {
  late final AuthCubit authCubit = context.read();
  Timer? countdownTimer;
  Duration myDuration = const Duration(minutes: 1);
  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void onCodeChanged(String code) => authCubit.setCode(code);

  @override
  void onVerifyTap(String? email) {
    if (email != null) {
      authCubit.setEmailVerify(email);
    }
    authCubit.verifyEmail();
  }

  void startTimer() {
    countdownTimer =
        Timer.periodic(const Duration(seconds: 1), (_) => setCountDown());
  }

  void stopTimer() {
    setState(() => countdownTimer!.cancel());
  }

  void resetTimer() {
    stopTimer();
    setState(() => myDuration = const Duration(minutes: 1));
  }

  void setCountDown() {
    const reduceSecondsBy = 1;
    if (mounted) {
      setState(
        () {
          final seconds = myDuration.inSeconds - reduceSecondsBy;
          if (seconds < 0) {
            countdownTimer!.cancel();
          } else {
            myDuration = Duration(seconds: seconds);
          }
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    String strDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = strDigits(myDuration.inMinutes.remainder(60));
    final seconds = strDigits(myDuration.inSeconds.remainder(60));

    final email = ModalRoute.of(context)?.settings.arguments as String?;

    return Scaffold(
      backgroundColor: primaryColor,
      body: Column(
        children: [
          Expanded(
            child: Container(
              clipBehavior: Clip.hardEdge,
              decoration: const BoxDecoration(
                color: whiteColor,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(25.0),
                ),
              ),
              child: Column(
                children: [
                  AppBar(backgroundColor: whiteColor, centerTitle: false),
                  Expanded(
                    child: ListView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(fixPadding * 2.0,
                          fixPadding / 2, fixPadding * 2.0, fixPadding * 2.0),
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            verificationContent(email),
                            heightSpace,
                            heightSpace,
                            heightSpace,
                            heightSpace,
                            otpField(email),
                            heightSpace,
                            heightSpace,
                            timer(minutes, seconds),
                            heightSpace,
                            heightSpace,
                            heightSpace,
                            heightSpace,
                            verifyButton(email)
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          resend(context),
        ],
      ),
    );
  }

  Widget verifyButton(String? email) {
    return GestureDetector(
      onTap: () => onVerifyTap(email),
      child: BlocListener<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is SignInLoading) {
            pleaseWaitDialog();
          } else if (state is VerifyEmailSuccess) {
            MainSnackBar.showSuccessMessage(context, state.message);
            Navigator.pushNamedAndRemoveUntil(
              context,
              '/bottomBar',
              (route) => false,
            );
          } else if (state is SignInFail) {
            // TODO : romeve this and use comment
            Navigator.pushNamedAndRemoveUntil(
              context,
              '/bottomBar',
              (route) => false,
            );
            //MainSnackBar.showErrorMessage(context, state.error);
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(
              vertical: fixPadding * 1.1, horizontal: fixPadding * 2.0),
          width: double.maxFinite,
          decoration: BoxDecoration(
            color: primaryColor,
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Text(
            "verify".tr(),
            style: bold20White,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  Future<dynamic> pleaseWaitDialog() {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: whiteColor,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Container(
            width: double.maxFinite,
            padding: const EdgeInsets.symmetric(
                vertical: fixPadding * 3.0, horizontal: fixPadding * 2.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircularProgressIndicator(
                  color: primaryColor,
                  backgroundColor: primaryColor.withOpacity(0.5),
                ),
                heightSpace,
                Text(
                  "please_wait".tr(),
                  style: bold20Primary,
                  textAlign: TextAlign.center,
                )
              ],
            ),
          ),
        );
      },
    );
  }

  Widget timer(String minutes, String seconds) {
    return Center(
      child: Text(
        "$minutes:$seconds",
        style: bold18Primary,
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget otpField(String? email) {
    return Center(
      child: Pinput(
        onCompleted: (value) {
          onVerifyTap(email);
        },
        onChanged: onCodeChanged,
        cursor: Container(
          width: 1.5,
          height: 22.0,
          color: primaryColor,
        ),
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        defaultPinTheme: PinTheme(
          height: 50.0,
          width: 50.0,
          margin: const EdgeInsets.symmetric(horizontal: fixPadding / 1.5),
          textStyle: semibold18Black,
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.0),
            boxShadow: boxShadow,
          ),
        ),
      ),
    );
  }

  Widget verificationContent(String? email) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("verification".tr(), style: bold20Black),
        heightSpace,
        if (email != null)
          Text("${"will_send".tr()} : $email", style: medium15Grey)
      ],
    );
  }

  Widget resend(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: const EdgeInsets.fromLTRB(fixPadding * 2.0, fixPadding * 1.5,
          fixPadding * 2.0, fixPadding * 7.5),
      alignment: Alignment.center,
      child: Text.rich(
        TextSpan(
          text: "not_receive".tr(),
          style: semibold16White.copyWith(
            color: whiteColor.withOpacity(0.7),
          ),
          children: [
            TextSpan(
              text: "resend".tr(),
              style: bold16White,
              recognizer: TapGestureRecognizer()
                ..onTap = () {
                  if (myDuration == const Duration(seconds: 0)) {
                    resetTimer();
                    startTimer();
                  }
                },
            ),
          ],
        ),
      ),
    );
  }
}
