import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:pn_fl_foody_user/features/auth/cubit/auth_cubit.dart';
import 'package:pn_fl_foody_user/global/widgets/loading_indicator.dart';
import 'package:pn_fl_foody_user/global/widgets/main_snack_bar.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

abstract class SignInViewCallBacks {
  // void onPhoneChanged(PhoneNumber phone);
  // void onPhoneSubmitted(String phone);
  void onUsernameChanged(String username);
  void onUsernameSubmitted(String username);
  void onPasswordChanged(String password);
  void onPasswordSubmitted(String password);
  void onPopInvokedWithResult(bool didPop, Object? result);
  void onSignInTap();
}

class SignInView extends StatelessWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    return const SignInScreen();
  }
}

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInfeaturestate();
}

class _SignInfeaturestate extends State<SignInScreen>
    implements SignInViewCallBacks {
  late final AuthCubit authCubit = context.read();
  DateTime? backPressTime;

  final usernameFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();
  // final phoneFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    usernameFocusNode.requestFocus();
  }

  @override
  void onUsernameChanged(String username) => authCubit.setUserName(username);

  @override
  void onUsernameSubmitted(String username) => passwordFocusNode.requestFocus();

  @override
  void onPasswordChanged(String password) => authCubit.setPassword(password);

  @override
  void onPasswordSubmitted(String password) => passwordFocusNode.unfocus();

  // @override
  // void onPhoneChanged(PhoneNumber phone) =>
  //     authCubit.setPhoneNumber(phone.number);

  // @override
  // void onPhoneSubmitted(String phone) => usernameFocusNode.requestFocus();

  @override
  void onSignInTap() => authCubit.signIn();

  @override
  void onPopInvokedWithResult(bool didPop, Object? result) {
    bool backStatus = onPopScope();
    if (backStatus) {
      exit(0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: onPopInvokedWithResult,
      child: Scaffold(
        backgroundColor: primaryColor,
        body: Column(
          children: [
            Expanded(
              child: Container(
                clipBehavior: Clip.hardEdge,
                width: double.maxFinite,
                decoration: const BoxDecoration(
                  color: whiteColor,
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(25.0),
                  ),
                ),
                child: SafeArea(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.all(fixPadding * 2.0),
                    children: [
                      signInContent(),
                      heightSpace,
                      heightSpace,
                      heightSpace,
                      heightSpace,
                      usernameField(),
                      heightSpace,
                      heightSpace,
                      passwordField(),
                      heightSpace,
                      heightSpace,
                      // mobileNumebrField(),
                      heightSpace,
                      heightSpace,
                      heightSpace,
                      heightSpace,
                      signInButton()
                    ],
                  ),
                ),
              ),
            ),
            signUpAndOtherOptions(context)
          ],
        ),
      ),
    );
  }

  signInButton() {
    return GestureDetector(
      onTap: onSignInTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: fixPadding * 1.1,
          horizontal: fixPadding * 2.0,
        ),
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: primaryColor,
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) async {
            if (state is SignInSuccess) {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              MainSnackBar.showSuccessMessage(context, "تم تسجيل الدخول بنجاح");

              await Future.delayed(const Duration(milliseconds: 600));
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/bottomBar',
                    (route) => false,
              );
            } else if (state is SignInFail) {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              MainSnackBar.showErrorMessage(context, state.error);
            }
          },
          builder: (context, state) {
            if (state is SignInLoading) {
              return const LoadingIndicator();
            }
            return Text(
              "sign_in".tr(),
              style: bold20White,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            );
          },
        ),
      ),
    );
  }

  Widget usernameField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("username".tr(), style: semibold16Black33),
        heightSpace,
        Container(
          width: double.maxFinite,
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.0),
            boxShadow: boxShadow,
          ),
          child: TextFormField(
            focusNode: usernameFocusNode,
            onChanged: onUsernameChanged,
            onFieldSubmitted: onUsernameSubmitted,
            cursorColor: primaryColor,
            style: medium15Black,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: "enter_username".tr(),
              hintStyle: medium15Grey,
              contentPadding: const EdgeInsets.symmetric(
                vertical: fixPadding * 1.45,
                horizontal: fixPadding * 2.0,
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget passwordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("password".tr(), style: semibold16Black33),
        heightSpace,
        Container(
          width: double.maxFinite,
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.0),
            boxShadow: boxShadow,
          ),
          child: TextFormField(
            focusNode: passwordFocusNode,
            onChanged: onPasswordChanged,
            onFieldSubmitted: onPasswordSubmitted,
            cursorColor: primaryColor,
            style: medium15Black,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: "enter_password".tr(),
              hintStyle: medium15Grey,
              contentPadding: const EdgeInsets.symmetric(
                vertical: fixPadding * 1.45,
                horizontal: fixPadding * 2.0,
              ),
            ),
          ),
        )
      ],
    );
  }

  // Widget mobileNumebrField() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       Text("phone_number".tr(), style: semibold16Black33),
  //       heightSpace,
  //       Container(
  //         width: double.maxFinite,
  //         decoration: BoxDecoration(
  //           color: whiteColor,
  //           borderRadius: BorderRadius.circular(10.0),
  //           boxShadow: boxShadow,
  //         ),
  //         child: IntlPhoneField(
  //           focusNode: phoneFocusNode,
  //           onChanged: onPhoneChanged,
  //           onSubmitted: onPhoneSubmitted,
  //           initialCountryCode: "IN",
  //           disableLengthCheck: true,
  //           showCountryFlag: false,
  //           flagsButtonMargin: const EdgeInsets.symmetric(
  //               horizontal: fixPadding * 1.2, vertical: fixPadding * 0.7),
  //           dropdownIcon: const Icon(
  //             Icons.keyboard_arrow_down_outlined,
  //             color: black33Color,
  //           ),
  //           dropdownIconPosition: IconPosition.trailing,
  //           dropdownTextStyle: semibold15Black33,
  //           dropdownDecoration: const BoxDecoration(
  //             border: Border(
  //               right: BorderSide(color: greyD9Color, width: 2.0),
  //             ),
  //           ),
  //           pickerDialogStyle: PickerDialogStyle(backgroundColor: whiteColor),
  //           keyboardType: TextInputType.phone,
  //           cursorColor: primaryColor,
  //           style: medium15Black,
  //           decoration: InputDecoration(
  //             border: InputBorder.none,
  //             hintText: "enter_phone".tr(),
  //             hintStyle: medium15Grey,
  //             contentPadding: const EdgeInsets.symmetric(
  //               vertical: fixPadding * 1.45,
  //               horizontal: fixPadding * 2.0,
  //             ),
  //           ),
  //         ),
  //       )
  //     ],
  //   );
  // }

  Widget signInContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("sign_in".tr(), style: bold20Black),
        heightSpace,
        Text("welcome".tr(), style: medium15Grey)
      ],
    );
  }

  Widget signUpAndOtherOptions(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: const EdgeInsets.symmetric(
          horizontal: fixPadding * 2.0, vertical: fixPadding * 1.5),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text.rich(
            TextSpan(
              text: "have_account".tr(),
              style: semibold16White.copyWith(
                color: whiteColor.withOpacity(0.7),
              ),
              children: [
                TextSpan(
                  text: "sign_up".tr(),
                  style: bold16White,
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      Navigator.pushNamed(context, '/signup');
                    },
                ),
              ],
            ),
          ),
          heightSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              socialBoxWidget("assets/auth/facebook.png"),
              widthSpace,
              widthSpace,
              socialBoxWidget("assets/auth/google.png"),
            ],
          )
        ],
      ),
    );
  }

  Widget socialBoxWidget(String image) {
    return Container(
      height: 50.0,
      width: 50.0,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: whiteColor,
      ),
      alignment: Alignment.center,
      child: Image.asset(
        image,
        height: 30.0,
        width: 30.0,
        fit: BoxFit.contain,
      ),
    );
  }

  bool onPopScope() {
    DateTime now = DateTime.now();
    if (backPressTime == null ||
        now.difference(backPressTime!) >= const Duration(seconds: 2)) {
      backPressTime = now;
      MainSnackBar.showAttentionMessage(context, "press_back".tr());

      return false;
    } else {
      return true;
    }
  }
}
