import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/ion.dart';
import 'package:iconify_flutter/icons/mdi.dart';
import 'package:pn_fl_foody_user/features/notification/cubit/notifications_cubit.dart';
import 'package:pn_fl_foody_user/global/di/di.dart';
import 'package:pn_fl_foody_user/global/utils/app_colors.dart';
import 'package:pn_fl_foody_user/global/widgets/fake_space_for_refresh.dart';
import 'package:pn_fl_foody_user/global/widgets/logo_loading_indicator.dart';
import 'package:pn_fl_foody_user/global/widgets/main_error_widget.dart';
import 'package:pn_fl_foody_user/global/widgets/main_snack_bar.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

import '../model/notification_model.dart';

abstract class NotificationViewCallBacks {
  void onTabSelected(String type);
  void onRemoveNotification(int selectedTabBar, String notificationId);
  void onPageChanged(int index);
  void onTryAgainTap();
  Future<void> onRefresh();
}

class NotificationView extends StatelessWidget {
  const NotificationView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => get<NotificationsCubit>(),
      child: const NotificationScreen(),
    );
  }
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _Notificationfeaturestate();
}

class _Notificationfeaturestate extends State<NotificationScreen>
    implements NotificationViewCallBacks {
  late final NotificationsCubit notificationsCubit = context.read();
  final tabBarList = ["new", "old"];
  int selectedTabBar = 0;

  PageController pageController = PageController();

  @override
  void initState() {
    super.initState();
    notificationsCubit.getNotifications(tabBarList[selectedTabBar]);
  }

  @override
  void onTabSelected(String type) => notificationsCubit.getNotifications(type);

  void onRemoveNotification(int selectedTabBar, String notificationId) {
    notificationsCubit.removeNotification(
        notificationId, tabBarList[selectedTabBar]);

    MainSnackBar.showSuccessMessage(context, "Removed from notification");
  }


  @override
  void onPageChanged(int index) {
    setState(() {
      selectedTabBar = index;
    });
    onTabSelected(tabBarList[index]);
  }

  @override
  Future<void> onRefresh() async => onTryAgainTap();

  @override
  void onTryAgainTap() => onTabSelected(tabBarList[selectedTabBar]);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: whiteColor,
        centerTitle: false,
        titleSpacing: 0.0,
        elevation: 0.0,
        title: Text("notifications".tr(), style: bold18Black),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          tabBar(),
          Expanded(
            child: PageView(
              controller: pageController,
              onPageChanged: onPageChanged,
              children: List.generate(
                tabBarList.length,
                (index) => notificationListView(size),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget emptyListContent(String message) {
    return Center(
      child: ListView(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(fixPadding * 2.0),
        children: [
          Center(
            child: Image.asset(
              "assets/icons/empty_bell.png",
              height: 70.0,
              fit: BoxFit.cover,
            ),
          ),
          heightSpace,
          height5Space,
          Text(
            message,
            style: bold18Grey,
            textAlign: TextAlign.center,
          ),
          heightSpace,
          heightSpace,
          heightSpace,
        ],
      ),
    );
  }

  Widget notificationListView(Size size) {
    return BlocBuilder<NotificationsCubit, NotificationsState>(
      builder: (context, state) {
        if (state is NotificationsLoading) {
          return const LogoLoadingIndicator();
        } else if (state is NotificationsSuccess) {
          return RefreshIndicator(
            onRefresh: onRefresh,
            child: ListView.builder(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(vertical: fixPadding),
              itemCount: state.notifications.length + 1,
              itemBuilder: (context, index) {
                if (index == state.notifications.length) {
                  return FakeSpaceForRefresh(
                    length: state.notifications.length,
                    limit: 7,
                  );
                }
                final notification = state.notifications[index];
                return notificationTile(notification);
              },
            ),
          );
        } else if (state is NotificationsEmpty) {
          return emptyListContent(state.message);
        } else if (state is NotificationsFail) {
          return MainErrorWidget(
            height: MediaQuery.sizeOf(context).height / 2.6,
            error: state.error,
            onTryAgainTap: onTryAgainTap,
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }

  Widget notificationTile(NotificationModel notification) {
    return Dismissible(
      key: UniqueKey(),
      onDismissed: (direction) {
        onRemoveNotification(selectedTabBar, notification.id);
      },
      background: Container(
        color: redColor,
        margin: const EdgeInsets.symmetric(vertical: fixPadding * 0.75),
        child: const Icon(
          Icons.delete,
          color: AppColors.white,
          size: 40,
        ),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(
            vertical: fixPadding * 0.75, horizontal: fixPadding * 2.0),
        padding: const EdgeInsets.all(fixPadding),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(10.0),
          boxShadow: boxShadow,
        ),
        child: Row(
          children: [
            Container(
              height: 50.0,
              width: 50.0,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: primaryColor,
              ),
              alignment: Alignment.center,
              child: notification.isFoodNotification == true
                  ? const Iconify(
                Mdi.food,
                color: whiteColor,
                size: 26.0,
              )
                  : const Iconify(
                Ion.restaurant,
                color: whiteColor,
                size: 24.0,
              ),
            ),
            widthSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(notification.title, style: medium16Black),
                  height5Space,
                  Text(notification.body, style: medium14Grey),
                  height5Space,
                  Text(
                    DateFormat('yyyy-MM-dd – HH:mm').format(notification.createdAt),
                    style: medium12Grey,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }


  Widget tabBar() {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: fixPadding, vertical: fixPadding * 1.5),
      width: double.maxFinite,
      color: recColor,
      child: Row(
        children: List.generate(
          tabBarList.length,
          (index) {
            return Expanded(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    selectedTabBar = index;
                    pageController.jumpToPage(selectedTabBar);
                  });
                  onTabSelected(tabBarList[index]);
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: fixPadding),
                  padding: const EdgeInsets.all(fixPadding * 0.8),
                  decoration: BoxDecoration(
                    color: selectedTabBar == index ? primaryColor : whiteColor,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  child: Text(
                    tabBarList[index].tr(),
                    style: selectedTabBar == index
                        ? semibold16White
                        : semibold16Black,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
