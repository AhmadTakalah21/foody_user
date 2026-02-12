import 'package:carousel_slider/carousel_slider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconify_flutter/iconify_flutter.dart';
import 'package:iconify_flutter/icons/ep.dart';
import 'package:pn_fl_foody_user/global/widgets/logo_loading_indicator.dart';
import 'package:pn_fl_foody_user/global/widgets/main_error_widget.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';
import 'package:pn_fl_foody_user/global/utils/constants.dart';
import '../../../global/dio/dio_client.dart';
import '../../nearestRestaurant/model/restaurant_model.dart';
import '../../product/product_view.dart';
import '../cubit/home_cubit.dart';
import '../model/category_model.dart';

abstract class HomeViewCallBacks {
  void onPageChanged(int index, CarouselPageChangedReason reason);
  void onSearchTap();
  void onFoodTap();
  void onSeeAllNearRestaurants();
  void onRestaurantTap(RestaurantModel restaurant);
  void onCategoryTap(BuildContext context, CategoryModel category);
  void onNotificationsTap();
  void fetchData();
  void onTryAgainTap();
  Future<void> onRefresh();
}

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return const HomeScreen();
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _Homefeaturestate();
}

class _Homefeaturestate extends State<HomeScreen> implements HomeViewCallBacks {
  late final HomeCubit homeCubit = context.read();
  int currentPosterIndex = 0;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
  void fetchData() {
    homeCubit.getCategories();
    homeCubit.getRecommended();
    homeCubit.getRestaurants();
    homeCubit.getProducts();
  }

  @override
  void onPageChanged(int index, CarouselPageChangedReason reason) {
    setState(() => currentPosterIndex = index);
  }

  @override
  void onSearchTap() => Navigator.pushNamed(context, '/search');

  @override
  void onFoodTap() => Navigator.pushNamed(context, '/foodDetail');

  @override
  void onSeeAllNearRestaurants() =>
      Navigator.pushNamed(context, '/nearestRestaurant');

  @override
  void onRestaurantTap(RestaurantModel restaurant) =>
      Navigator.pushNamed(context, '/restaurantDetail', arguments: restaurant);

  void onCategoryTap(BuildContext context, CategoryModel category) {
    if (category.isSup == true) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProductView(
            supCategoryId: category.id,
            title: category.name,
          ),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ProductView(
            categoryId: category.id,
            title: category.name,
          ),
        ),
      );
    }
  }



  @override
  void onNotificationsTap() => Navigator.pushNamed(context, '/notification');

  @override
  Future<void> onRefresh() async => onTryAgainTap();

  @override
  void onTryAgainTap() => fetchData();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 75.0,
        automaticallyImplyLeading: false,
        backgroundColor: whiteColor,
        centerTitle: false,
        titleSpacing: 20.0,
        title: headerTitle(),
      ),
      body: RefreshIndicator(
        onRefresh: onRefresh,
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: fixPadding * 3.0),
          children: [
            searchBox(),
            heightSpace,
            heightSpace,
            banners(size),
            heightSpace,
            heightSpace,
            category(),
            heightSpace,
            recommendedForUserListContent(),
            heightSpace,
            restaurantNearUserListContent(),
            heightSpace,
            productOrderedListContent()
          ],
        ),
      ),
    );
  }

  Widget productOrderedListContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title("product_ordered".tr(), () {}),
        height5Space,
        BlocBuilder<HomeCubit, HomeState>(
          buildWhen: (previous, current) => current is ProductsState,
          builder: (context, state) {
            if (state is ProductsLoading) {
              return const LogoLoadingIndicator();
            } else if (state is ProductsSuccess) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(fixPadding),
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(
                    state.products.length,
                    (index) {
                      final product = state.products[index];
                      return GestureDetector(
                        onTap: onFoodTap,
                        child: Container(
                          width: 160,
                          margin: const EdgeInsets.symmetric(
                              horizontal: fixPadding),
                          padding: const EdgeInsets.all(fixPadding),
                          decoration: BoxDecoration(
                            color: whiteColor,
                            borderRadius: BorderRadius.circular(10.0),
                            boxShadow: boxShadow,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              imageWidget(product.toJson(), () {}),
                              heightSpace,
                              Text(
                                product.name,
                                style: semibold16Black,
                                overflow: TextOverflow.ellipsis,
                              ),
                              heightBox(fixPadding * 0.3),
                              Text(
                                product.restaurant,
                                style: medium12Grey,
                                overflow: TextOverflow.ellipsis,
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            } else if (state is ProductsEmpty) {
              return MainErrorWidget(error: state.message);
            } else if (state is ProductsFail) {
              return MainErrorWidget(
                error: state.error,
                onTryAgainTap: onTryAgainTap,
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ],
    );
  }

  Widget restaurantNearUserListContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title("near_you".tr(), onSeeAllNearRestaurants),
        height5Space,
        BlocBuilder<HomeCubit, HomeState>(
          buildWhen: (previous, current) => current is RestaurantsState,
          builder: (context, state) {
            if (state is RestaurantsLoading) {
              return const LogoLoadingIndicator();
            } else if (state is RestaurantsSuccess) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(fixPadding),
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(
                    state.restaurants.length,
                    (index) {
                      final restaurant = state.restaurants[index];
                      return GestureDetector(
                        onTap: () => onRestaurantTap(restaurant),
                        child: Container(
                          width: 160.0,
                          margin: const EdgeInsets.symmetric(
                              horizontal: fixPadding),
                          padding: const EdgeInsets.all(fixPadding),
                          decoration: BoxDecoration(
                            color: whiteColor,
                            borderRadius: BorderRadius.circular(10.0),
                            boxShadow: boxShadow,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              imageWidget(restaurant.toJson(), () {
                                setState(() {
                                  // restaurant.isFavorite =
                                  //     !(restaurantData['isFavorite'] as bool);
                                });
                              }),
                              heightSpace,
                              Text(
                                restaurant.name,
                                style: semibold14Black,
                                overflow: TextOverflow.ellipsis,
                              ),
                              heightBox(fixPadding * 0.3),
                              Text(
                                restaurant.address?.city ?? '',
                                style: medium12Grey,
                                overflow: TextOverflow.ellipsis,
                              ),
                              heightBox(fixPadding * 0.3),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.grade_rounded,
                                    color: yellowColor,
                                    size: 15.0,
                                  ),
                                  width5Space,
                                  Expanded(
                                    child: Text(
                                      restaurant.rate.toString(),
                                      style: medium12Black,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            } else if (state is RestaurantsEmpty) {
              return MainErrorWidget(error: state.message);
            } else if (state is RestaurantsFail) {
              return MainErrorWidget(
                error: state.error,
                onTryAgainTap: onTryAgainTap,
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ],
    );
  }

  Widget recommendedForUserListContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title("recommended".tr(), () {}),
        height5Space,
        BlocBuilder<HomeCubit, HomeState>(
          buildWhen: (previous, current) => current is RecommendedState,
          builder: (context, state) {
            if (state is RecommendedLoading) {
              return const LogoLoadingIndicator();
            } else if (state is RecommendedSuccess) {
              return SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(fixPadding),
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(
                    state.recommended.length,
                    (index) {
                      final recommended = state.recommended[index];

                      return GestureDetector(
                        onTap: onFoodTap,
                        child: Container(
                          width: 160,
                          margin: const EdgeInsets.symmetric(
                              horizontal: fixPadding),
                          padding: const EdgeInsets.all(fixPadding),
                          decoration: BoxDecoration(
                            color: whiteColor,
                            borderRadius: BorderRadius.circular(10.0),
                            boxShadow: boxShadow,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              imageWidget(
                                recommended.toJson(),
                                () {
                                  setState(() {
                                    // recommendedItemData['isFavorite'] =
                                    //     !(recommendedItemData['isFavorite']
                                    //         as bool);
                                  });
                                },
                              ),
                              heightSpace,
                              Text(
                                recommended.name,
                                style: semibold14Black,
                                overflow: TextOverflow.ellipsis,
                              ),
                              heightBox(fixPadding * 0.3),
                              Text(
                                recommended.description,
                                style: medium12Grey,
                                overflow: TextOverflow.ellipsis,
                              ),
                              heightBox(fixPadding * 0.3),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.grade_rounded,
                                    color: yellowColor,
                                    size: 15.0,
                                  ),
                                  widthBox(fixPadding * 0.3),
                                  Expanded(
                                    child: Text(
                                      recommended.stars.toString(),
                                      style: medium12Black,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  width5Space,
                                  Text(
                                    "\$${recommended.defaultPrice.toStringAsFixed(2)}",
                                    style: semibold14Black,
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            } else if (state is RecommendedEmpty) {
              return MainErrorWidget(error: state.message);
            } else if (state is RecommendedFail) {
              return MainErrorWidget(
                error: state.error,
                onTryAgainTap: onTryAgainTap,
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ],
    );
  }

  Widget category() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: fixPadding * 2.0),
          child: Text("categories".tr(), style: bold16Black),
        ),
        height5Space,
        BlocBuilder<HomeCubit, HomeState>(
          buildWhen: (previous, current) => current is CategoriesState,
          builder: (context, state) {
            if (state is CategoriesLoading) {
              return const LogoLoadingIndicator();
            } else if (state is CategoriesSuccess) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(fixPadding),
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                child: Row(
                  children: List.generate(
                    state.categories.length,
                    (index) {
                      final category = state.categories[index];
                      return Padding(
                        padding:
                            const EdgeInsets.symmetric(horizontal: fixPadding),
                        child: InkWell(
                          onTap: () => onCategoryTap(context, category),
                          child: Column(
                            children: [
                              Container(
                                height: 70.0,
                                width: 70.0,
                                decoration: BoxDecoration(
                                  color: recColor,
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                alignment: Alignment.center,
                                child: (category.image != null && category.image != 'null')
                                    ? Image.network(
                                  '$storagePath${category.image}',
                                  height: 50.0,
                                  width: 50.0,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => Image.asset(
                                    'assets/home/category1.png',
                                    height: 50.0,
                                    width: 50.0,
                                    fit: BoxFit.cover,
                                  ),
                                )
                                    : Image.asset(
                                  'assets/home/category1.png',
                                  height: 50.0,
                                  width: 50.0,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              height5Space,
                              Text(category.name, style: semibold14Black)
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            } else if (state is CategoriesEmpty) {
              return MainErrorWidget(error: state.message);
            } else if (state is CategoriesFail) {
              return MainErrorWidget(
                error: state.error,
                onTryAgainTap: onTryAgainTap,
              );
            } else {
              return const SizedBox.shrink();
            }
          },
        ),
      ],
    );
  }

  Widget imageWidget(Map<String, dynamic> itemData, Function() onTap) {
    return Container(
      padding: const EdgeInsets.all(fixPadding * 0.5),
      height: 78.0,
      width: double.maxFinite,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        image: DecorationImage(
          image: AssetImage(
            itemData['image'].toString(),
          ),
          fit: BoxFit.cover,
        ),
      ),
      alignment: Alignment.topRight,
      child: GestureDetector(
        onTap: () {
          onTap();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: blackColor,
              behavior: SnackBarBehavior.floating,
              duration: const Duration(milliseconds: 1500),
              content: Text(
                itemData['isFavorite'] == true
                    ? "Added to favourite"
                    : "Removed from favourite",
                style: semibold16White,
              ),
            ),
          );
        },
        child: Container(
          height: 25.0,
          width: 25.0,
          decoration: BoxDecoration(
            color: primaryColor.withOpacity(0.4),
            borderRadius: BorderRadius.circular(5.0),
          ),
          child: Icon(
            itemData['isFavorite'] == true
                ? CupertinoIcons.heart_fill
                : CupertinoIcons.heart,
            color: whiteColor,
            size: 20.0,
          ),
        ),
      ),
    );
  }

  Widget title(String text, Function() onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: fixPadding * 2.0),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: bold16Black,
            ),
          ),
          widthSpace,
          InkWell(
            onTap: onTap,
            child: Text("see_more".tr(), style: bold12Primary),
          )
        ],
      ),
    );
  }

  Widget banners(Size size) {
    return Column(
      children: [
        CarouselSlider(
          items: [
            banner1(),
            banner2(size),
            banner3(size),
          ],
          options: CarouselOptions(
            autoPlay: true,
            height: 150,
            viewportFraction: 1.0,
            initialPage: currentPosterIndex,
            onPageChanged: onPageChanged,
          ),
        ),
        heightSpace,
        heightSpace,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            3,
            (index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: fixPadding / 4),
                height: 8.0,
                width: currentPosterIndex == index ? 25.0 : 8.0,
                decoration: BoxDecoration(
                  color:
                      currentPosterIndex == index ? primaryColor : greyD9Color,
                  borderRadius: BorderRadius.circular(10.0),
                ),
              );
            },
          ),
        )
      ],
    );
  }

  Widget banner3(Size size) {
    return Container(
      padding: EdgeInsets.only(right: size.width * 0.13),
      margin: const EdgeInsets.symmetric(horizontal: fixPadding * 2.0),
      width: double.maxFinite,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        image: const DecorationImage(
          image: AssetImage("assets/home/banner3.png"),
          fit: BoxFit.cover,
        ),
      ),
      alignment: Alignment.centerRight,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "HOT\nOFFER",
            style: extrabold28White.copyWith(height: 1.2),
            textAlign: TextAlign.center,
          ),
          heightSpace,
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: fixPadding * 2.0, vertical: fixPadding * 0.6),
            decoration: BoxDecoration(
                color: primaryColor, borderRadius: BorderRadius.circular(5.0)),
            child: const Text(
              "Buy Now",
              style: extrabold16White,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
          )
        ],
      ),
    );
  }

  Widget banner2(Size size) {
    return Container(
      padding: EdgeInsets.only(left: size.width * 0.12),
      margin: const EdgeInsets.symmetric(horizontal: fixPadding * 2.0),
      width: double.maxFinite,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        image: const DecorationImage(
          image: AssetImage("assets/home/banner2.png"),
          fit: BoxFit.cover,
        ),
      ),
      alignment: Alignment.centerLeft,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Delicious\nFood Menu",
            style: extrabold28White.copyWith(height: 1.2),
            textAlign: TextAlign.center,
          ),
          heightSpace,
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: fixPadding * 2.0, vertical: fixPadding * 0.6),
            decoration: BoxDecoration(
                color: primaryColor, borderRadius: BorderRadius.circular(5.0)),
            child: const Text(
              "Order Now",
              style: extrabold16White,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
            ),
          )
        ],
      ),
    );
  }

  Widget banner1() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: fixPadding * 3.0),
      margin: const EdgeInsets.symmetric(horizontal: fixPadding * 2.0),
      width: double.maxFinite,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        image: const DecorationImage(
          image: AssetImage("assets/home/banner1.png"),
          fit: BoxFit.cover,
        ),
      ),
      alignment: Alignment.centerRight,
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "BUY 1\nGET 1",
            style: extrabold30White,
          ),
          height5Space,
          Text(
            "ITALIAN FOOD",
            style: medium16White,
            overflow: TextOverflow.ellipsis,
          )
        ],
      ),
    );
  }

  Widget searchBox() {
    return GestureDetector(
      onTap: onSearchTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: fixPadding * 2.0),
        padding: const EdgeInsets.all(fixPadding),
        width: double.maxFinite,
        decoration: BoxDecoration(
          color: recColor,
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Row(
          children: [
            const Icon(Icons.search, color: greyColor, size: 24.0),
            widthSpace,
            Expanded(child: Text("search_cravings".tr(), style: semibold16Grey))
          ],
        ),
      ),
    );
  }

  Widget headerTitle() {
    return Row(
      children: [
        Container(
          height: 45.0,
          width: 45.0,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.0),
            image: const DecorationImage(
              image: AssetImage("assets/profile/user-image.png"),
            ),
          ),
        ),
        widthSpace,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${"hello".tr()} Perry",
                style: bold16Black,
                overflow: TextOverflow.ellipsis,
              ),
              heightBox(2),
              Text(
                "choose_favorite".tr(),
                style: medium14Grey,
                overflow: TextOverflow.ellipsis,
              )
            ],
          ),
        ),
        widthSpace,
        GestureDetector(
          onTap: onNotificationsTap,
          child: Container(
            height: 40.0,
            width: 40.0,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: whiteColor,
              boxShadow: boxShadow,
            ),
            alignment: Alignment.center,
            child: const Iconify(
              Ep.bell_filled,
              color: primaryColor,
              size: 22.0,
            ),
          ),
        )
      ],
    );
  }
}
