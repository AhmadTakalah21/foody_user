import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pn_fl_foody_user/features/app_manager/cubit/app_manager_cubit.dart';
import 'package:pn_fl_foody_user/global/localization/supported_locales.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

abstract class SettingsViewCallBacks {
  void onSetNotifications();
  void onSetIsShareLocation();
  void onSaveTap();
  void onChangeLanguageTap();
}

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const SettingsScreen();
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _Settingsfeaturestate();
}

class _Settingsfeaturestate extends State<SettingsScreen>
    implements SettingsViewCallBacks {
  late final AppManagerCubit appManagerCubit = context.read();
  bool isNotificationOn = true;
  bool isShareLocation = false;
  late bool isArabic = context.locale == SupportedLocales.arabic;

  @override
  void onSetNotifications() {
    setState(() {
      isNotificationOn = !isNotificationOn;
    });
  }

  @override
  void onSetIsShareLocation() {
    setState(() {
      isShareLocation = !isShareLocation;
    });
  }

  @override
  void onChangeLanguageTap() {
    setState(() {
      isArabic = !isArabic;
    });
    if (isArabic) {
      context.setLocale(SupportedLocales.arabic);
    } else {
      context.setLocale(SupportedLocales.english);
    }
    appManagerCubit.emitLanuageChangedState();
  }

  @override
  void onSaveTap() {
    // TODO: implement onSaveTap
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteColor,
        centerTitle: false,
        titleSpacing: 0.0,
        title: Text("settings".tr(), style: bold18Black),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(fixPadding * 2.0, fixPadding / 2,
            fixPadding * 2.0, fixPadding * 2.0),
        children: [
          settingsWithSwitch(
              "notifications".tr(), isNotificationOn, onSetNotifications),
          heightSpace,
          heightSpace,
          settingsWithSwitch(
            "share_location".tr(),
            isShareLocation,
            onSetIsShareLocation,
          ),
          heightSpace,
          heightSpace,
          settingsWithSwitch(
            "current_language".tr(),
            isArabic,
            onChangeLanguageTap,
          ),
          heightSpace,
          heightSpace,
          clearCache()
        ],
      ),
      bottomNavigationBar: saveButton(),
    );
  }

  Widget saveButton() {
    return GestureDetector(
      onTap: onSaveTap,
      child: Container(
        margin:
            EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        padding: const EdgeInsets.symmetric(
            vertical: fixPadding * 1.3, horizontal: fixPadding * 2.0),
        width: double.maxFinite,
        color: primaryColor,
        child: Text(
          "save".tr(),
          style: bold18White,
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget clearCache() {
    return Container(
      padding: const EdgeInsets.all(fixPadding * 1.5),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(10.0),
        boxShadow: boxShadow,
      ),
      child: Text("clear_cache".tr(), style: medium16Black),
    );
  }

  Widget settingsWithSwitch(String title, bool value, Function() onTap) {
    return Container(
      padding: const EdgeInsets.all(fixPadding * 1.5),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(10.0),
        boxShadow: boxShadow,
      ),
      child: Row(
        children: [
          Expanded(child: Text(title, style: medium16Black)),
          width5Space,
          GestureDetector(
            onTap: onTap,
            child: Container(
              width: 35.0,
              height: 20.0,
              padding: const EdgeInsets.symmetric(horizontal: fixPadding * 0.3),
              decoration: BoxDecoration(
                color: value ? primaryColor : greyD9Color,
                borderRadius: BorderRadius.circular(20.0),
              ),
              child: AnimatedAlign(
                duration: const Duration(milliseconds: 30),
                alignment: value ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  height: 14.0,
                  width: 14.0,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: whiteColor,
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
