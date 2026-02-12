import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconify_flutter/icons/heroicons.dart';
import 'package:iconify_flutter/icons/ic.dart';
import 'package:iconify_flutter/icons/icon_park_solid.dart';
import 'package:iconify_flutter/icons/ion.dart';
import 'package:iconify_flutter/icons/majesticons.dart';
import 'package:iconify_flutter/icons/material_symbols.dart';
import 'package:iconify_flutter/icons/mdi.dart';
import 'package:pn_fl_foody_user/features/app_manager/cubit/app_manager_cubit.dart';
import 'package:pn_fl_foody_user/features/auth/cubit/auth_cubit.dart';
import 'package:pn_fl_foody_user/features/profile/view/widgets/profile_option_widget.dart';
import 'package:pn_fl_foody_user/features/profile/view/widgets/user_info_widget.dart';
import 'package:pn_fl_foody_user/global/widgets/loading_indicator.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

import '../../bottom_bar.dart';

abstract class ProfileViewCallBacks {
  void onLogoutTap();
  void onEditProfileTap();
  void onNotificationsTap();
  void onAddressesTap();
  void onPaymentMethodsTap();
  void onSettingsTap();
  void onFavoriteTap();
  void onTermsTap();
  void onPrivacyTap();
  void onHelpTap();
  Future<void> showlogoutDialog(BuildContext context);
  void onCancelTap();
}

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return const ProfileScreen();
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _Profilefeaturestate();
}

class _Profilefeaturestate extends State<ProfileScreen>
    implements ProfileViewCallBacks {
  late final AuthCubit authCubit = context.read();
  @override
  void onLogoutTap() => authCubit.signOut();

  @override
  void onAddressesTap() => Navigator.pushNamed(context, '/address');

  @override
  void onCancelTap() => Navigator.pop(context);

  @override
  void onEditProfileTap() => Navigator.pushNamed(context, '/editProfile');

  @override
  void onFavoriteTap() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const BottomBar(index: 1),
      ),
    );
  }

  @override
  void onSettingsTap() => Navigator.pushNamed(context, '/settings');

  @override
  void onHelpTap() => Navigator.pushNamed(context, '/helpAndSupport');

  @override
  void onNotificationsTap() => Navigator.pushNamed(context, '/notification');

  @override
  void onPaymentMethodsTap() =>
      Navigator.pushNamed(context, '/paymentMethod', arguments: 1);

  @override
  void onPrivacyTap() => Navigator.pushNamed(context, '/privacyPolicy');

  @override
  void onTermsTap() => Navigator.pushNamed(context, '/termsAndCondition');

  @override
  Future<void> showlogoutDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          clipBehavior: Clip.hardEdge,
          insetPadding: const EdgeInsets.all(fixPadding * 2.0),
          backgroundColor: whiteColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(fixPadding * 2.0),
                child: Column(
                  children: [
                    Center(
                      child: Image.asset(
                        "assets/profile/logout.png",
                        height: 57.0,
                        width: 57.0,
                      ),
                    ),
                    heightSpace,
                    Text(
                      "sure_logout".tr(),
                      style: semibold18Black,
                      textAlign: TextAlign.center,
                    )
                  ],
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: onCancelTap,
                      child: Container(
                        padding: const EdgeInsets.all(fixPadding * 1.1),
                        width: double.maxFinite,
                        color: primaryColor,
                        alignment: Alignment.center,
                        child: Text(
                          "cancel".tr(),
                          style: bold18White,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ),
                  widthBox(fixPadding * 0.3),
                  Expanded(
                    child: GestureDetector(
                      onTap: onLogoutTap,
                      child: Container(
                        padding: const EdgeInsets.all(fixPadding * 1.1),
                        width: double.maxFinite,
                        color: primaryColor,
                        alignment: Alignment.center,
                        child: BlocConsumer<AuthCubit, AuthState>(
                          listener: (context, state) {
                            if (state is SignOutSuccess) {
                              Navigator.pushNamedAndRemoveUntil(
                                  context, '/signin', (route) => false);
                            } else if (state is SignInFail) {
                              // TODO : romeve this and use comment
                              // MainSnackBar.showErrorMessage(
                              //     context, state.error);
                              Navigator.pushNamedAndRemoveUntil(
                                  context, '/signin', (route) => false);
                            }
                          },
                          builder: (context, state) {
                            if (state is SignInLoading) {
                              return const LoadingIndicator(size: 30);
                            }
                            return Text(
                              "logout".tr(),
                              style: bold18White,
                              overflow: TextOverflow.ellipsis,
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppManagerCubit, AppManagerState>(
      listener: (context, state) {
        if (state is LanguageChanged) {
          setState(() {});
        }
      },
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: whiteColor,
          centerTitle: false,
          title: Text("profile".tr(), style: bold18Black),
        ),
        body: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(fixPadding * 2.0, fixPadding / 2,
              fixPadding * 2.0, fixPadding * 4.0),
          children: [
            UserInfoWidget(onEditProfileTap: onEditProfileTap),
            heightSpace,
            heightSpace,
            ProfileOptionWidget(
              icon: Mdi.bell,
              title: "notifications".tr(),
              onTap: onNotificationsTap,
            ),
            heightSpace,
            heightSpace,
            ProfileOptionWidget(
              icon: Heroicons.map_pin_solid,
              title: "addresses".tr(),
              onTap: onAddressesTap,
            ),
            heightSpace,
            heightSpace,
            ProfileOptionWidget(
              icon: Majesticons.creditcard,
              title: "payment_methods".tr(),
              onTap: onPaymentMethodsTap,
            ),
            heightSpace,
            heightSpace,
            ProfileOptionWidget(
              icon: Ion.heart_sharp,
              title: "favourite".tr(),
              onTap: onFavoriteTap,
            ),
            heightSpace,
            heightSpace,
            ProfileOptionWidget(
              icon: MaterialSymbols.settings,
              title: "settings".tr(),
              onTap: onSettingsTap,
            ),
            heightSpace,
            heightSpace,
            ProfileOptionWidget(
              icon: Ion.document_text,
              title: "terms_and_conditions".tr(),
              onTap: onTermsTap,
            ),
            heightSpace,
            heightSpace,
            ProfileOptionWidget(
              icon: IconParkSolid.info,
              title: "privacy_policy".tr(),
              onTap: onPrivacyTap,
            ),
            heightSpace,
            heightSpace,
            ProfileOptionWidget(
              icon: Ic.baseline_headphones,
              title: "help_and_support".tr(),
              onTap: onHelpTap,
            ),
            heightSpace,
            heightSpace,
            ProfileOptionWidget(
              icon: Majesticons.logout,
              title: "logout".tr(),
              onTap: () => showlogoutDialog(context),
            ),
          ],
        ),
      ),
    );
  }
}
