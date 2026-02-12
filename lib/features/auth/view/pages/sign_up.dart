import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:pn_fl_foody_user/features/auth/cubit/auth_cubit.dart';
import 'package:pn_fl_foody_user/global/widgets/loading_indicator.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

abstract class SignUpViewCallBacks {
  void onPhoneChanged(String phone);
  void onPhoneSubmitted(String phone);
  void onUsernameChanged(String username);
  void onUsernameSubmitted(String username);
  void onPasswordChanged(String password);
  void onPasswordSubmitted(String password);
  void onEmailChanged(String email);
  void onEmailSubmitted(String email);
  void onSignUpTap();
}

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return const SignUpScreen();
  }
}

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpfeaturestate();
}

class _SignUpfeaturestate extends State<SignUpScreen>
    implements SignUpViewCallBacks {
  late final AuthCubit authCubit = context.read();

  final usernameFocusNode = FocusNode();
  final passwordFocusNode = FocusNode();
  final phoneFocusNode = FocusNode();
  final emailFocusNode = FocusNode();
  final emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    usernameFocusNode.requestFocus();
  }

  @override
  void onEmailChanged(String email) => authCubit.setEmail(email);

  @override
  void onEmailSubmitted(String email) => phoneFocusNode.requestFocus();

  @override
  void onPasswordChanged(String password) =>
      authCubit.setPasswordSignUp(password);

  @override
  void onPasswordSubmitted(String password) => emailFocusNode.requestFocus();

  @override
  void onPhoneChanged(String phone) => authCubit.setPhoneNumberSignUp(phone);

  @override
  void onPhoneSubmitted(String phone) => phoneFocusNode.unfocus();

  @override
  void onSignUpTap() => authCubit.signUp();

  @override
  void onUsernameChanged(String username) =>
      authCubit.setUserNameSignUp(username);

  @override
  void onUsernameSubmitted(String username) => passwordFocusNode.requestFocus();

  @override
  void dispose() {
    usernameFocusNode.dispose();
    passwordFocusNode.dispose();
    phoneFocusNode.dispose();
    emailFocusNode.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                            signUpContent(),
                            heightSpace,
                            heightSpace,
                            heightSpace,
                            heightSpace,
                            userNameField(),
                            heightSpace,
                            heightSpace,
                            passwordField(),
                            heightSpace,
                            heightSpace,
                            emailField(),
                            heightSpace,
                            heightSpace,
                            mobileNumberField(),
                            heightSpace,
                            heightSpace,
                            signUpButton()
                          ],
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          signInAndOtherOptions(context)
        ],
      ),
    );
  }

  Widget signUpButton() {
    return GestureDetector(
      onTap: onSignUpTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
            vertical: fixPadding * 1.1, horizontal: fixPadding * 2.0),
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: primaryColor,
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is SignUpSuccess) {
              Navigator.pushNamed(
                context,
                '/verification',
                arguments: emailController.text,
              );
            } else if (state is SignInFail) {
              // TODO : romeve this and use comment
              // Navigator.pushNamed(
              //   context,
              //   '/verification',
              //   arguments: emailController.text,
              // );
              //MainSnackBar.showErrorMessage(context, state.error);
            }
          },
          builder: (context, state) {
            if (state is SignInLoading) {
              return const LoadingIndicator();
            }
            return Text(
              "sign_up".tr(),
              style: bold20White,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            );
          },
        ),
      ),
    );
  }

  Widget mobileNumberField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("phone_number".tr(), style: semibold16Black33),
        heightSpace,
        Container(
          width: double.maxFinite,
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.0),
            boxShadow: boxShadow,
          ),
          child: IntlPhoneField(
            focusNode: phoneFocusNode,
            onChanged: (phone) {
              authCubit.setPhoneNumberSignUp(phone.completeNumber);
            },
            onSubmitted: (val) {
              FocusScope.of(context).unfocus();
            },
            initialCountryCode: "SY",
            disableLengthCheck: true,
            showCountryFlag: false,
            flagsButtonMargin: const EdgeInsets.symmetric(
                horizontal: fixPadding * 1.2, vertical: fixPadding * 0.7),
            dropdownIcon: const Icon(
              Icons.keyboard_arrow_down_outlined,
              color: black33Color,
            ),
            dropdownIconPosition: IconPosition.trailing,
            dropdownTextStyle: semibold15Black33,
            dropdownDecoration: const BoxDecoration(
              border: Border(
                right: BorderSide(color: greyD9Color, width: 2.0),
              ),
            ),
            pickerDialogStyle: PickerDialogStyle(backgroundColor: whiteColor),
            keyboardType: TextInputType.phone,
            cursorColor: primaryColor,
            style: medium15Black,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: "enter_phone".tr(),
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


  Widget emailField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("email".tr(), style: semibold16Black33),
        heightSpace,
        Container(
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.0),
            boxShadow: boxShadow,
          ),
          child: TextField(
            controller: emailController,
            focusNode: emailFocusNode,
            onChanged: onEmailChanged,
            onSubmitted: onEmailSubmitted,
            style: medium15Black,
            cursorColor: primaryColor,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: "enter_email".tr(),
              hintStyle: medium15Grey,
              contentPadding: const EdgeInsets.symmetric(
                  vertical: fixPadding * 1.45, horizontal: fixPadding * 1.5),
            ),
          ),
        )
      ],
    );
  }

  Widget userNameField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("username".tr(), style: semibold16Black33),
        heightSpace,
        Container(
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.0),
            boxShadow: boxShadow,
          ),
          child: TextField(
            focusNode: usernameFocusNode,
            onChanged: onUsernameChanged,
            onSubmitted: onUsernameSubmitted,
            style: medium15Black,
            cursorColor: primaryColor,
            keyboardType: TextInputType.name,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: "enter_username".tr(),
              hintStyle: medium15Grey,
              contentPadding: const EdgeInsets.symmetric(
                  vertical: fixPadding * 1.45, horizontal: fixPadding * 1.5),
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
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.0),
            boxShadow: boxShadow,
          ),
          child: TextField(
            focusNode: passwordFocusNode,
            onChanged: onPasswordChanged,
            onSubmitted: onPasswordSubmitted,
            style: medium15Black,
            cursorColor: primaryColor,
            keyboardType: TextInputType.name,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: "enter_password".tr(),
              hintStyle: medium15Grey,
              contentPadding: const EdgeInsets.symmetric(
                  vertical: fixPadding * 1.45, horizontal: fixPadding * 1.5),
            ),
          ),
        )
      ],
    );
  }

  Widget signUpContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("sign_up".tr(), style: bold20Black),
        heightSpace,
        Text("welcome_create".tr(), style: medium15Grey)
      ],
    );
  }

  Widget signInAndOtherOptions(BuildContext context) {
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
              text: "already".tr(),
              style: semibold16White.copyWith(
                color: whiteColor.withOpacity(0.7),
              ),
              children: [
                TextSpan(
                  text: "sign_in".tr(),
                  style: bold16White,
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      Navigator.pushNamed(context, '/signin');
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
              widthSpace,
              widthSpace,
              socialBoxWidget("assets/auth/apple.png"),
            ],
          )
        ],
      ),
    );
  }

  socialBoxWidget(String image) {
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
}
