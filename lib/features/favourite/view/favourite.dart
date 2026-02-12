import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:pn_fl_foody_user/features/cart/cubit/cart_cubit.dart';
import 'package:pn_fl_foody_user/features/favourite/cubit/favorite_cubit.dart';
import 'package:pn_fl_foody_user/features/product/model/product_model.dart';
import 'package:pn_fl_foody_user/global/di/di.dart';
import 'package:pn_fl_foody_user/global/widgets/fake_space_for_refresh.dart';
import 'package:pn_fl_foody_user/global/widgets/logo_loading_indicator.dart';
import 'package:pn_fl_foody_user/global/widgets/main_error_widget.dart';
import 'package:pn_fl_foody_user/global/widgets/main_snack_bar.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

import '../../nearestRestaurant/model/restaurant_model.dart';

abstract class FavouriteViewCallBacks {
  void onTabSelected(String type);
  void onRemoveRestaurant(int id);
  void onPageChanged(int index);
  void onRamoveFood(int id);
  void onRestaurantTap(RestaurantModel restaurant);
  void onTryAgainTap();
  Future<void> onRefresh();
}

class FavouriteView extends StatelessWidget {
  const FavouriteView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => get<FavoriteCubit>(),
      child: const FavouriteScreen(),
    );
  }
}

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _Favouritefeaturestate();
}

class _Favouritefeaturestate extends State<FavouriteScreen>
    implements FavouriteViewCallBacks {
  late final FavoriteCubit favoriteCubit = context.read();

  final tabBarList = ["foods", "restaurants"];
  int selectedTabBar = 0;
  PageController pageController = PageController();

  @override
  void initState() {
    super.initState();
    // favoriteCubit.getItems(tabBarList[selectedTabBar]);
  }

  @override
  void onTabSelected(String type) => favoriteCubit.getItems(type);

  @override
  void onPageChanged(int index) {
    setState(() {
      selectedTabBar = index;
    });
    onTabSelected(tabBarList[index]);
  }

  @override
  void onRamoveFood(int id) {
    // favoriteCubit.removeFood(id);
    MainSnackBar.showErrorMessage(context, "favorite_removed".tr());
  }

  @override
  void onRestaurantTap(RestaurantModel restaurant) {
    Navigator.pushNamed(context, '/restaurantDetail', arguments: restaurant);
  }

  @override
  void onRemoveRestaurant(int id) {
    // favoriteCubit.removeRestaurant(id);
    MainSnackBar.showErrorMessage(context, "favorite_removed".tr());
  }

  @override
  Future<void> onRefresh() async => onTryAgainTap();

  @override
  void onTryAgainTap() =>
      favoriteCubit.getItems(tabBarList[selectedTabBar]);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: whiteColor,
        elevation: 0.0,
        centerTitle: false,
        titleSpacing: 20.0,
        title: Text("favourite".tr(), style: bold18Black),
      ),
      body: Column(
        children: [
          tabBar(),
          Expanded(
            child: PageView(
              controller: pageController,
              onPageChanged: onPageChanged,
              children: [
                // foodFavouriteListContent(size),
                rastaurantFavouriteListContent(size),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget rastaurantFavouriteListContent(Size size) {
    return BlocBuilder<FavoriteCubit, FavoriteState>(
      buildWhen: (previous, current) => current is FavoriteRestaurantsState,
      builder: (context, state) {
        if (state is FavoriteRestaurantsLoading) {
          return const LogoLoadingIndicator();
        } else if (state is FavoriteRestaurantsSuccess) {
          return RefreshIndicator(
            onRefresh: onRefresh,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: fixPadding),
              itemCount: state.restaurants.length + 1,
              itemBuilder: (context, index) {
                if (index == state.restaurants.length) {
                  return FakeSpaceForRefresh(
                    length: state.restaurants.length,
                    limit: 6,
                  );
                }
                final restaurant = state.restaurants[index];
                return restaurantTile(size, restaurant);
              },
            ),
          );
        } else if (state is FavoriteRestaurantsEmpty) {
          return emptyListContent(state.message);
        } else if (state is FavoriteRestaurantsFail) {
          return MainErrorWidget(
              error: state.error, onTryAgainTap: onTryAgainTap);
        } else {
          return const SizedBox.shrink();
        }
      },
    );
  }

  // Widget foodFavouriteListContent(Size size) {
  //   return BlocBuilder<FavoriteCubit, FavoriteState>(
  //     buildWhen: (previous, current) => current is FavoriteFoodState,
  //     builder: (context, state) {
  //       if (state is FavoriteFoodLoading) {
  //         return const LogoLoadingIndicator();
  //       } else if (state is FavoriteFoodSuccess) {
  //         return RefreshIndicator(
  //           onRefresh: onRefresh,
  //           child: ListView.builder(
  //             padding: const EdgeInsets.symmetric(vertical: fixPadding),
  //             itemCount: state.foods.length + 1,
  //             itemBuilder: (context, index) {
  //               if (index == state.foods.length) {
  //                 if (index == state.foods.length) {
  //                   return FakeSpaceForRefresh(
  //                     length: state.foods.length,
  //                     limit: 6,
  //                   );
  //                 }
  //               }
  //               final item = state.foods[index];
  //               return foodTile(size, item);
  //             },
  //           ),
  //         );
  //       } else if (state is FavoriteFoodEmpty) {
  //         return emptyListContent(state.message);
  //       } else if (state is FavoriteFoodFail) {
  //         return MainErrorWidget(
  //           error: state.error,
  //           onTryAgainTap: onTryAgainTap,
  //         );
  //       } else {
  //         return const SizedBox.shrink();
  //       }
  //     },
  //   );
  // }

  Widget restaurantTile(Size size, RestaurantModel restaurant) {
    return Slidable(
      key: UniqueKey(),
      endActionPane: ActionPane(
        extentRatio: 0.15,
        motion: const ScrollMotion(),
        children: [
          GestureDetector(
            onTap: () => onRemoveRestaurant(restaurant.id),
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: fixPadding),
              width: size.width * 0.15,
              decoration: BoxDecoration(
                color: redColor,
                borderRadius: BorderRadius.circular(10.0),
              ),
              alignment: Alignment.center,
              child: Image.asset(
                "assets/icons/delete-icon.png",
                height: 24.0,
                width: 24.0,
                fit: BoxFit.contain,
                color: whiteColor,
              ),
            ),
          )
        ],
      ),
      child: GestureDetector(
        onTap: () => onRestaurantTap(restaurant),
        child: Container(
          padding: const EdgeInsets.all(fixPadding),
          margin: const EdgeInsets.symmetric(
              vertical: fixPadding, horizontal: fixPadding * 2.0),
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.0),
            boxShadow: boxShadow,
          ),
          child: Row(
            children: [
              Container(
                height: 68.0,
                width: 68.0,
                decoration: BoxDecoration(
                  color: whiteColor,
                  borderRadius: BorderRadius.circular(10.0),
                  // image: DecorationImage(
                  //   image: AssetImage(restaurant.logo),
                  //   fit: BoxFit.cover,
                  // ),
                ),
              ),
              widthSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      restaurant.name,
                      style: medium16Black,
                      overflow: TextOverflow.ellipsis,
                    ),
                    height5Space,
                    Text(
                      restaurant.address?.city ?? '',
                      style: medium12Grey,
                      overflow: TextOverflow.ellipsis,
                    ),
                    height5Space,
                    Row(
                      children: [
                        const Icon(
                          Icons.grade_rounded,
                          color: yellowColor,
                          size: 17.0,
                        ),
                        width5Space,
                        Expanded(
                          child: Text(
                            "${restaurant.rate} (${restaurant.review ?? "_"})",
                            style: medium14Black,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget foodTile(Size size, ProductModel item) {
    return Slidable(
      key: UniqueKey(),
      endActionPane: ActionPane(
        extentRatio: 0.15,
        motion: const ScrollMotion(),
        children: [
          GestureDetector(
            onTap: () => onRamoveFood(item.id),
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: fixPadding),
              width: size.width * 0.15,
              decoration: BoxDecoration(
                color: redColor,
                borderRadius: BorderRadius.circular(10.0),
              ),
              alignment: Alignment.center,
              child: Image.asset(
                "assets/icons/delete-icon.png",
                height: 24.0,
                width: 24.0,
                fit: BoxFit.contain,
                color: whiteColor,
              ),
            ),
          )
        ],
      ),
      child: GestureDetector(
        onTap: () {
          Navigator.pushNamed(context, '/foodDetail');
        },
        child: Container(
          padding: const EdgeInsets.all(fixPadding),
          margin: const EdgeInsets.symmetric(
              vertical: fixPadding, horizontal: fixPadding * 2.0),
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.0),
            boxShadow: boxShadow,
          ),
          child: Row(
            children: [
              Container(
                height: 68.0,
                width: 68.0,
                decoration: BoxDecoration(
                  color: whiteColor,
                  borderRadius: BorderRadius.circular(10.0),
                  // image: DecorationImage(
                     // image: AssetImage(item.image),
                  //   fit: BoxFit.cover,
                  // ),
                ),
              ),
              widthSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: medium16Black,
                      overflow: TextOverflow.ellipsis,
                    ),
                    height5Space,
                    // Text(
                    //   item.restaurant,
                    //   style: medium14Grey,
                    //   overflow: TextOverflow.ellipsis,
                    // ),
                    height5Space,
                    Row(
                      children: [
                        const Icon(
                          Icons.grade_rounded,
                          color: yellowColor,
                          size: 17.0,
                        ),
                        width5Space,
                        Expanded(
                          child: Text(
                            "${item.rate} (${item.review ?? "_"})",
                            style: medium14Black,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        width5Space,
                        Text(
                          "\$${item.price?.toStringAsFixed(2)}",
                          style: bold16Primary,
                        )
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget emptyListContent(String text) {
    return Center(
      child: ListView(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(fixPadding * 2.0),
        children: [
          Center(
            child: Image.asset(
              "assets/icons/empty-favorites.png",
              height: 65.0,
              fit: BoxFit.cover,
            ),
          ),
          heightSpace,
          height5Space,
          Text(
            text,
            style: bold18Grey,
            textAlign: TextAlign.center,
          )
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
