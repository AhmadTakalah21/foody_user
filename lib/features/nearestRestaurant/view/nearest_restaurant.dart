import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pn_fl_foody_user/features/nearestRestaurant/cubit/nearest_restaurants_cubit.dart';
import 'package:pn_fl_foody_user/global/di/di.dart';
import 'package:pn_fl_foody_user/global/utils/app_colors.dart';
import 'package:pn_fl_foody_user/global/widgets/loading_indicator.dart';
import 'package:pn_fl_foody_user/global/widgets/main_error_widget.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';

import '../../../global/dio/dio_client.dart';
import '../model/restaurant_model.dart';

abstract class NearestRestaurantViewCallbacks {
  void onBackTap();
  void onTryAgainTap();
  Future<void> onRefresh();
  void onRestaurantTap(RestaurantModel restaurant);
  void onFavoriteTap(RestaurantModel restaurant);
}


class NearestRestaurantView extends StatelessWidget {
  const NearestRestaurantView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => get<NearestRestaurantsCubit>(),
      child: const NearestRestaurantScreen(),
    );
  }
}

class NearestRestaurantScreen extends StatefulWidget {
  const NearestRestaurantScreen({super.key});

  @override
  State<NearestRestaurantScreen> createState() =>
      _NearestRestaurantfeaturestate();
}

class _NearestRestaurantfeaturestate extends State<NearestRestaurantScreen>
    implements NearestRestaurantViewCallbacks {
  late final NearestRestaurantsCubit nearestRestaurantsCubit =
  context.read<NearestRestaurantsCubit>();

  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
    nearestRestaurantsCubit.getNearestRestaurants();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 100 &&
        !nearestRestaurantsCubit.isLoading &&
        nearestRestaurantsCubit.hasMore) {
      nearestRestaurantsCubit.getNearestRestaurants();
    }
  }

  @override
  void onBackTap() => Navigator.pop(context);

  @override
  Future<void> onRefresh() async {
    nearestRestaurantsCubit.resetPagination();
    await nearestRestaurantsCubit.getNearestRestaurants();
  }

  @override
  void onTryAgainTap() => onRefresh();

  @override
  void onRestaurantTap(RestaurantModel restaurant) =>
      Navigator.pushNamed(context, '/restaurantDetail', arguments: restaurant);

  @override
  void onFavoriteTap(RestaurantModel restaurant) {
    setState(() {
      restaurant.isFavorite = !restaurant.isFavorite;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: blackColor,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(milliseconds: 1500),
        content: Text(
          restaurant.isFavorite
              ? "Added to favourite"
              : "Removed from favourite",
          style: semibold16White,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: whiteColor,
        centerTitle: false,
        titleSpacing: 0.0,
        leading: IconButton(
          onPressed: onBackTap,
          icon: const Icon(Icons.west, color: blackColor),
        ),
        title: const Text("Restaurants Near You", style: bold18Black),
      ),
      body: BlocBuilder<NearestRestaurantsCubit, NearestRestaurantsState>(
        builder: (context, state) {
          if (state is NearestRestaurantsLoading && nearestRestaurantsCubit.page == 1) {
            return const LoadingIndicator(color: AppColors.black);
          } else if (state is NearestRestaurantsSuccess) {
            return RefreshIndicator(
              onRefresh: onRefresh,
              child: ListView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(
                    fixPadding * 2.0, fixPadding / 2, fixPadding * 2.0, fixPadding * 2.0),
                children: [
                  Wrap(
                    runSpacing: fixPadding * 1.5,
                    spacing: fixPadding * 1.5,
                    children: List.generate(
                      state.restaurants.length,
                          (index) {
                        final restaurant = state.restaurants[index];
                        return GestureDetector(
                          onTap: () => onRestaurantTap(restaurant),
                          child: Container(
                            width: (size.width - 55) / 2,
                            padding: const EdgeInsets.all(fixPadding),
                            decoration: BoxDecoration(
                              color: whiteColor,
                              borderRadius: BorderRadius.circular(10.0),
                              boxShadow: boxShadow,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(fixPadding * 0.5),
                                  height: 78.0,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10.0),
                                    image: DecorationImage(
                                      image: NetworkImage('$storagePath${restaurant.coverImage}'),
                                      onError: (_, __) => const AssetImage('assets/images/placeholder.png'),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  alignment: Alignment.topRight,
                                  child: GestureDetector(
                                    onTap: () => onFavoriteTap(restaurant),
                                    child: Container(
                                      height: 25.0,
                                      width: 25.0,
                                      decoration: BoxDecoration(
                                        color: primaryColor.withOpacity(0.4),
                                        borderRadius: BorderRadius.circular(5.0),
                                      ),
                                      child: Icon(
                                        restaurant.isFavorite
                                            ? CupertinoIcons.heart_fill
                                            : CupertinoIcons.heart,
                                        color: whiteColor,
                                        size: 20.0,
                                      ),
                                    ),
                                  ),
                                ),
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
                                    const Icon(Icons.grade_rounded,
                                        color: yellowColor, size: 15.0),
                                    width5Space,
                                    Expanded(
                                      child: Text(
                                        restaurant.rate?.toStringAsFixed(1) ?? '0.0',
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
                  const SizedBox(height: 20),
                  if (nearestRestaurantsCubit.isLoading)
                    const Center(child: CircularProgressIndicator()),
                ],
              ),
            );
          } else if (state is NearestRestaurantsEmpty) {
            return MainErrorWidget(error: state.message);
          } else if (state is NearestRestaurantsFail) {
            return MainErrorWidget(
              error: state.error,
              onTryAgainTap: onTryAgainTap,
            );
          } else {
            return const SizedBox.shrink();
          }
        },
      ),
    );
  }
}

