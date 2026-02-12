import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pn_fl_foody_user/features/orders/cubit/orders_cubit.dart';
import 'package:pn_fl_foody_user/global/di/di.dart';
import 'package:pn_fl_foody_user/global/utils/app_colors.dart';
import 'package:pn_fl_foody_user/global/widgets/fake_space_for_refresh.dart';
import 'package:pn_fl_foody_user/global/widgets/logo_loading_indicator.dart';
import 'package:pn_fl_foody_user/global/widgets/main_error_widget.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

import '../../../global/dio/dio_client.dart';
import '../model/order_response_model.dart';

abstract class OrdersViewCallBacks {
  void onTabSelected(String ordersType);
  void onPageChanged(int index);
  void onTryAgainTap();
  Future<void> onRefresh();
}

class OrdersView extends StatelessWidget {
  const OrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => get<OrdersCubit>(),
      child: const OrdersScreen(),
    );
  }
}

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _Ordersfeaturestate();
}

class _Ordersfeaturestate extends State<OrdersScreen>
    implements OrdersViewCallBacks {
  final tabBarList = ["ongoing", "history"];
  late final OrdersCubit ordersCubit = context.read();
  final _scrollController = ScrollController();

  int selectedTabBar = 0;
  PageController pageController = PageController();

  @override
  void initState() {
    super.initState();

    ordersCubit.getOrders(
      type: tabBarList[selectedTabBar],
      isRefresh: true,
    );

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        final state = ordersCubit.state;
        if (state is OrdersSuccess && state.hasMore) {
          ordersCubit.getOrders(
            type: tabBarList[selectedTabBar],
          );
        }
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void onTabSelected(String ordersType) {
    ordersCubit.getOrders(type: ordersType, isRefresh: true);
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
        automaticallyImplyLeading: false,
        backgroundColor: whiteColor,
        centerTitle: false,
        titleSpacing: 20.0,
        title: Text("orders".tr(), style: bold18Black),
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
                    (index) => ordersList(size),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget ordersList(Size size) {
    return BlocBuilder<OrdersCubit, OrdersState>(
      builder: (context, state) {
        if (state is OrdersLoading) {
          return const LogoLoadingIndicator();
        } else if (state is OrdersSuccess) {
          return RefreshIndicator(
            onRefresh: onRefresh,
            child: ListView.builder(
              controller: _scrollController,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(
                  horizontal: fixPadding * 2.0, vertical: fixPadding),
              itemCount: state.orders.length + 1,
              itemBuilder: (context, index) {
                if (index == state.orders.length) {
                  return FakeSpaceForRefresh(
                    length: state.orders.length,
                    limit: 6,
                  );
                }
                final order = state.orders[index];
                return listContent(context, size, order);
              },
            ),
          );
        } else if (state is OrdersEmpty) {
          return MainErrorWidget(error: state.message);
        } else if (state is OrdersFail) {
          return MainErrorWidget(
            error: state.error,
            onTryAgainTap: onTryAgainTap,
          );
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }

  Widget listContent(BuildContext context, Size size, OrderModel order) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          '/orderDetail',
          arguments: order,
        );
      },
      child: Container(
        height: 90.0,
        margin: const EdgeInsets.symmetric(vertical: fixPadding),
        clipBehavior: Clip.hardEdge,
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(10.0),
          boxShadow: boxShadow,
        ),
        child: Row(
          children: [
            imageBox(order.restaurant.coverImage),
            Expanded(
              child: Stack(
                children: [
                  orderContent(size, order),
                  statusBox(order.status),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget imageBox(String image) {
    return Container(
      width: 65.0,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage("$storagePath/$image"),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget statusBox(String status) {
    final Map<String, (String label, Color color)> statusMapping = {
      "REJECTED": ("rejected", Colors.red),
      "WAITING": ("waiting", Colors.orange),
      "APPROVED": ("approved", Colors.green),
      "PROCESSING": ("processing", Colors.blue),
      "UNDER_DELIVERY": ("under_delivery", primaryColor),
      "COMPLETED": ("completed", Colors.teal),
    };

    const fallback = ("unknown", greyColor);
    final (label, color) = statusMapping[status.toUpperCase()] ?? fallback;

    return Align(
      alignment: Alignment.bottomRight,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: fixPadding * 1.5,
          vertical: fixPadding / 2,
        ),
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(10.0),
          ),
        ),
        child: Text(
          label.tr(),
          style: bold14Grey.copyWith(color: color),
        ),
      ),
    );
  }


  Widget orderContent(Size size, OrderModel order) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: fixPadding),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  order.restaurant.name,
                  style: medium16Black,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              widthSpace,
              Text("${order.items.length} Items", style: semibold14Grey),
            ],
          ),
          heightBox(3.0),
          Row(
            children: [
              Container(
                height: 12.0,
                width: 12.0,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: primaryColor, width: 2.0),
                ),
              ),
              width5Space,
              Expanded(
                child: Text(
                  order.id.toString(),
                  style: semibold14Grey,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          heightBox(3.0),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: size.width - 240),
            child: Text(
              "\$${order.totalPrice}",
              style: bold16Black,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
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
                    color:
                    selectedTabBar == index ? primaryColor : whiteColor,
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
