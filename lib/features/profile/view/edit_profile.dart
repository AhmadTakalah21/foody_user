import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pn_fl_foody_user/features/profile/cubit/profile_cubit.dart';
import 'package:pn_fl_foody_user/global/di/di.dart';
import 'package:pn_fl_foody_user/global/widgets/loading_indicator.dart';
import 'package:pn_fl_foody_user/global/widgets/main_snack_bar.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

abstract class EditProfileViewCallBacks {
  void onPhoneChanged(String phone);
  void onPhoneSubmitted(String phone);
  void onNameChanged(String name);
  void onNameSubmitted(String name);
  void onEmailChanged(String email);
  void onEmailSubmitted(String email);
  void onSetImage(String type);
  void onSaveTap();
}

class EditProfileView extends StatelessWidget {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => get<ProfileCubit>(),
      child: const EditProfileScreen(),
    );
  }
}

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfilefeaturestate();
}

class _EditProfilefeaturestate extends State<EditProfileScreen>
    implements EditProfileViewCallBacks {
  late final ProfileCubit profileCubit = context.read();

  final nameFocusNode = FocusNode();
  final emailFocusNode = FocusNode();
  final phoneFocusNode = FocusNode();

  @override
  void initState() {
    nameFocusNode.requestFocus();
    super.initState();
  }

  @override
  void onEmailChanged(String email) => profileCubit.setEmail(email);

  @override
  void onEmailSubmitted(String email) => phoneFocusNode.requestFocus();

  @override
  void onNameChanged(String name) => profileCubit.setName(name);

  @override
  void onNameSubmitted(String name) => emailFocusNode.requestFocus();

  @override
  void onPhoneChanged(String phone) => profileCubit.setPhone(phone);

  @override
  void onPhoneSubmitted(String phone) => phoneFocusNode.unfocus();

  @override
  void onSetImage(String type) => profileCubit.setImage(type);

  @override
  void onSaveTap() => profileCubit.editProfile();

  @override
  void dispose() {
    nameFocusNode.dispose();
    emailFocusNode.dispose();
    phoneFocusNode.dispose();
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
        title: Text("edit_profile".tr(), style: bold18Black),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(fixPadding * 2.0, fixPadding * 1.5,
            fixPadding * 2.0, fixPadding * 2.0),
        physics: const BouncingScrollPhysics(),
        children: [
          userProfileImage(size),
          heightSpace,
          heightSpace,
          heightSpace,
          nameField(),
          heightSpace,
          heightSpace,
          emailField(),
          heightSpace,
          heightSpace,
          phoneNumberField(),
        ],
      ),
      bottomNavigationBar: saveButton(),
    );
  }

  Widget saveButton() {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is EditProfileSuccess) {
          Navigator.pop(context);
          MainSnackBar.showSuccessMessage(context, state.message);
        } else if (state is EditProfileFail) {
          MainSnackBar.showErrorMessage(context, state.error);
        }
      },
      builder: (context, state) {
        Widget child = Text(
          "save".tr(),
          style: bold18White,
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
        );
        var onTap = onSaveTap;
        if (state is EditProfileLoading) {
          child = const Column(
            mainAxisSize: MainAxisSize.min,
            children: [LoadingIndicator(size: 30)],
          );
          onTap = () {};
        }
        return GestureDetector(
          onTap: onTap,
          child: Container(
            margin: EdgeInsets.only(
                bottom: MediaQuery.viewInsetsOf(context).bottom),
            padding: const EdgeInsets.symmetric(
                vertical: fixPadding * 1.3, horizontal: fixPadding * 2.0),
            width: double.maxFinite,
            color: primaryColor,
            child: child,
          ),
        );
      },
    );
  }

  Widget phoneNumberField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("phone_number".tr(), style: semibold16Black),
        heightSpace,
        Container(
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.0),
            boxShadow: boxShadow,
          ),
          child: TextField(
            focusNode: phoneFocusNode,
            onChanged: onPhoneChanged,
            onSubmitted: onPhoneSubmitted,
            style: medium15Black,
            cursorColor: primaryColor,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: "enter_phone".tr(),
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

  Widget userProfileImage(Size size) {
    return Center(
      child: SizedBox(
        height: size.height * 0.13 + 2,
        width: size.height * 0.13 + 2,
        child: Stack(
          children: [
            Container(
              height: size.height * 0.13,
              width: size.height * 0.13,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: AssetImage("assets/profile/user-image.png"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: GestureDetector(
                onTap: changeImageSheet,
                child: Container(
                  height: size.height * 0.046,
                  width: size.height * 0.046,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: primaryColor,
                  ),
                  alignment: Alignment.center,
                  child: Image.asset(
                    "assets/icons/camera.png",
                    color: whiteColor,
                    height: size.height * 0.027,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Future<dynamic> changeImageSheet() {
    return showModalBottomSheet(
      backgroundColor: whiteColor,
      isScrollControlled: true,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20.0),
        ),
      ),
      builder: (context) {
        return ListView(
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(fixPadding * 2.0),
          children: [
            Text(
              "options".tr(),
              style: bold18Black,
              textAlign: TextAlign.center,
            ),
            heightSpace,
            heightSpace,
            imageChangeOption("assets/icons/camera.png", "camera"),
            heightSpace,
            height5Space,
            imageChangeOption("assets/icons/gallery.png", "gallery"),
            heightSpace,
            height5Space,
            imageChangeOption("assets/icons/delete-icon.png", "remove"),
          ],
        );
      },
    );
  }

  Widget imageChangeOption(String icon, String title) {
    return InkWell(
      onTap: () => onSetImage(title),
      child: Row(
        children: [
          Container(
            height: 40.0,
            width: 40.0,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: primaryColor,
            ),
            alignment: Alignment.center,
            child: Image.asset(
              icon,
              color: whiteColor,
              height: 22,
              fit: BoxFit.contain,
            ),
          ),
          widthSpace,
          Expanded(child: Text(title.tr(), style: semibold16Black))
        ],
      ),
    );
  }
}
