import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pn_fl_foody_user/features/profile/cubit/profile_cubit.dart';
import 'package:pn_fl_foody_user/global/di/di.dart';
import 'package:pn_fl_foody_user/global/widgets/loading_indicator.dart';
import 'package:pn_fl_foody_user/global/widgets/main_snack_bar.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

abstract class HelpAndSupportViewCallBacks {
  void onNameChanged(String name);
  void onNameSubmitted(String name);
  void onEmailChanged(String email);
  void onEmailSubmitted(String email);
  void onMessageChanged(String message);
  void onMessageSubmitted(String message);
  void onSubmitTap();
}

class HelpAndSupportView extends StatelessWidget {
  const HelpAndSupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => get<ProfileCubit>(),
      child: const HelpAndSupportScreen(),
    );
  }
}

class HelpAndSupportScreen extends StatefulWidget {
  const HelpAndSupportScreen({super.key});

  @override
  State<HelpAndSupportScreen> createState() => _HelpAndSupportfeaturestate();
}

class _HelpAndSupportfeaturestate extends State<HelpAndSupportScreen>
    implements HelpAndSupportViewCallBacks {
  late final ProfileCubit profileCubit = context.read();

  final nameFocusNode = FocusNode();
  final emailFocusNode = FocusNode();
  final messageFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    nameFocusNode.requestFocus();
  }

  @override
  void onEmailChanged(String email) {
    profileCubit.setHelpEmail(email);
  }

  @override
  void onEmailSubmitted(String email) {
    messageFocusNode.requestFocus();
  }

  @override
  void onMessageChanged(String message) {
    profileCubit.setHelpMessage(message);
  }

  @override
  void onMessageSubmitted(String message) {
    messageFocusNode.unfocus();
  }

  @override
  void onNameChanged(String name) {
    profileCubit.setHelpName(name);
  }

  @override
  void onNameSubmitted(String name) {
    emailFocusNode.requestFocus();
  }

  @override
  void onSubmitTap() {
    profileCubit.askForHelp();
  }

  @override
  void dispose() {
    nameFocusNode.dispose();
    emailFocusNode.dispose();
    messageFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: whiteColor,
        titleSpacing: 0.0,
        title: Text("help_and_support".tr(), style: bold18Black),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(fixPadding * 2.0),
        children: [
          Center(
            child: Image.asset(
              "assets/profile/helpImage.png",
              height: size.height * 0.25,
              fit: BoxFit.cover,
            ),
          ),
          heightSpace,
          heightSpace,
          heightSpace,
          nameField(),
          heightSpace,
          heightSpace,
          emailField(),
          heightSpace,
          heightSpace,
          messageField(),
        ],
      ),
      bottomNavigationBar: submitButton(context),
    );
  }

  Widget submitButton(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is AskForHelpSuccess) {
          Navigator.pop(context);
          MainSnackBar.showErrorMessage(context, state.message);
        } else if (state is AskForHelpFail) {
          MainSnackBar.showErrorMessage(context, state.error);
        }
      },
      builder: (context, state) {
        Widget child = Text(
          "submit".tr(),
          style: bold18White,
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
        );
        var onTap = onSubmitTap;
        if (state is AskForHelpLoading) {
          onTap = () {};
          child = const Column(
            mainAxisSize: MainAxisSize.min,
            children: [LoadingIndicator(size: 30)],
          );
        }
        return GestureDetector(
          onTap: onTap,
          child: Container(
            margin: EdgeInsets.only(
                bottom: MediaQuery.viewInsetsOf(context).bottom),
            width: double.maxFinite,
            padding: const EdgeInsets.symmetric(
                vertical: fixPadding * 1.3, horizontal: fixPadding * 2.0),
            color: primaryColor,
            child: child,
          ),
        );
      },
    );
  }

  Widget messageField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("message".tr(), style: semibold16Black),
        heightSpace,
        Container(
          height: 120.0,
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.0),
            boxShadow: boxShadow,
          ),
          child: TextField(
            focusNode: messageFocusNode,
            onChanged: onMessageChanged,
            onSubmitted: onMessageSubmitted,
            expands: true,
            minLines: null,
            maxLines: null,
            textAlignVertical: TextAlignVertical.top,
            style: medium15Black,
            cursorColor: primaryColor,
            keyboardType: TextInputType.text,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: "enter_message".tr(),
              hintStyle: medium15Grey,
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: fixPadding * 1.5, vertical: fixPadding * 1.4),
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
        Text("email".tr(), style: semibold16Black),
        heightSpace,
        Container(
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.0),
            boxShadow: boxShadow,
          ),
          child: TextField(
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
                  horizontal: fixPadding * 1.5, vertical: fixPadding * 1.4),
            ),
          ),
        )
      ],
    );
  }

  Widget nameField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("name".tr(), style: semibold16Black),
        heightSpace,
        Container(
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.0),
            boxShadow: boxShadow,
          ),
          child: TextField(
            focusNode: nameFocusNode,
            onChanged: onNameChanged,
            onSubmitted: onNameSubmitted,
            style: medium15Black,
            cursorColor: primaryColor,
            keyboardType: TextInputType.name,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: "enter_name".tr(),
              hintStyle: medium15Grey,
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: fixPadding * 1.5, vertical: fixPadding * 1.4),
            ),
          ),
        )
      ],
    );
  }
}
