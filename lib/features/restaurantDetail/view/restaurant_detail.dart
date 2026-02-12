import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:pn_fl_foody_user/features/cart/cubit/cart_cubit.dart';
// import 'package:pn_fl_foody_user/features/foodDetail/cubit/food_detail_cubit.dart';
import 'package:pn_fl_foody_user/features/product/model/product_model.dart';
import 'package:pn_fl_foody_user/features/restaurantDetail/cubit/restaurant_details_cubit.dart';
import 'package:pn_fl_foody_user/global/di/di.dart';
import 'package:pn_fl_foody_user/global/utils/app_colors.dart';
import 'package:pn_fl_foody_user/global/widgets/loading_indicator.dart';
import 'package:pn_fl_foody_user/global/widgets/main_error_widget.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';
import 'package:pn_fl_foody_user/widget/column_builder.dart';
import 'package:readmore/readmore.dart';
import 'package:share_plus/share_plus.dart';

import '../../../global/dio/dio_client.dart';
import '../../nearestRestaurant/model/restaurant_model.dart';
import '../model/restaurant_details_model.dart';

abstract class RestaurantDetailViewCallBacks {
  void onBackTap();
  void onFavoriteRestaurantTap();
  Future<void> onShareTap();
  void onFavoriteFoodTap(bool isFavorite);
  void onFoodTap(ProductModel food);
  void onViewAllReviewsTap();
  void onOrderFoodTap();
  void onTryAgainTap();

}

class RestaurantDetailView extends StatelessWidget {
  const RestaurantDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final restaurant =
    ModalRoute.of(context)?.settings.arguments as RestaurantModel;
    return BlocProvider(
      create: (context) => get<RestaurantDetailsCubit>()
        ..getRestaurantDetails(restaurant.id),
      child: RestaurantDetailScreen(restaurant: restaurant),
    );

  }
}

class RestaurantDetailScreen extends StatefulWidget {
  const RestaurantDetailScreen({super.key, required this.restaurant});

  final RestaurantModel restaurant;

  @override
  State<RestaurantDetailScreen> createState() =>
      _RestaurantDetailfeaturestate();
}

class _RestaurantDetailfeaturestate extends State<RestaurantDetailScreen>
    implements RestaurantDetailViewCallBacks {
  late final RestaurantDetailsCubit restaurantDetailsCubit = context.read();
  GoogleMapController? mapController;

  List<Marker> allMarkers = [];

  static const CameraPosition _currentPosition =
  CameraPosition(target: LatLng(51.497351, -0.127758), zoom: 14);

  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    restaurantDetailsCubit.getRestaurantDetails(widget.restaurant.id);
  }

  @override
  void onBackTap() => Navigator.pop(context);

  @override
  void onFavoriteFoodTap(bool isFavorite) {
    setState(() {
      isFavorite = !isFavorite;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: blackColor,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(milliseconds: 1500),
        content: Text(
          isFavorite ? "Added to favourite" : "Removed from favourite",
          style: semibold16White,
        ),
      ),
    );
  }

  @override
  void onFavoriteRestaurantTap() {
    setState(() {
      isFavorite = !isFavorite;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: blackColor,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(milliseconds: 1500),
        content: Text(
          isFavorite ? "Added to favourite" : "Removed from favourite",
          style: semibold16White,
        ),
      ),
    );
  }

  @override
  void onFoodTap(ProductModel food) {
    Navigator.pushNamed(
      context,
      '/foodDetail',
      arguments: food,
    );
  }



  @override
  void onOrderFoodTap() => Navigator.pushNamed(
    context,
    '/restuarantFood',
    arguments: {
      'restaurantId':widget.restaurant.id,
      'restaurantName': widget.restaurant.name,
    },
  );


  @override
  Future<void> onShareTap() async {
    // TODO implement
    await SharePlus.instance.share(ShareParams(text: "Restaurant"));
  }

  @override
  void onViewAllReviewsTap() =>
      Navigator.pushNamed(context, '/reviews', arguments: {
        "type": "restaurant",
        "id": widget.restaurant.id,
      });

  @override
  void onTryAgainTap() =>
      restaurantDetailsCubit.getRestaurantDetails(widget.restaurant.id);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          header(size, context),
          BlocBuilder<RestaurantDetailsCubit, RestaurantDetailsState>(
            builder: (context, state) {
              if (state is RestaurantDetailsLoading) {
                return const SliverToBoxAdapter(
                  child: LoadingIndicator(color: AppColors.black),
                );
              } else if (state is RestaurantDetailsSuccess) {
                final restaurant = state.restaurantDetails;
                return SliverList(
                  delegate: SliverChildListDelegate(
                    [
                      Padding(
                        padding: const EdgeInsets.all(fixPadding * 2.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            restaurantInfo(restaurant),
                            heightSpace,
                            heightSpace,
                            description(state.restaurantDetails.description),
                            heightSpace,
                            heightSpace,
                            restaurantLocation(
                              double.tryParse(state.restaurantDetails.address.lat) ?? 0.0,
                              double.tryParse(state.restaurantDetails.address.lang) ?? 0.0,
                            ),
                          ],
                        ),
                      ),
                      heightSpace,
                      heightSpace,
                      mostPopularListContent(restaurant.mostPopular),
                      heightSpace,
                      reviews(restaurant.reviews),
                      heightBox(fixPadding * 1.25),
                    ],
                  ),
                );
              } else if (state is RestaurantDetailsFail) {
                return SliverToBoxAdapter(
                  child: MainErrorWidget(
                    error: state.error,
                    onTryAgainTap: onTryAgainTap,
                  ),
                );
              } else {
                return const SliverToBoxAdapter();
              }
            },
          ),
        ],
      ),
      bottomNavigationBar: orderFoodNowButton(),
    );
  }


  Widget orderFoodNowButton() {
    return GestureDetector(
      onTap: onOrderFoodTap,
      child: Container(
        width: double.maxFinite,
        color: primaryColor,
        padding: const EdgeInsets.symmetric(
            vertical: fixPadding * 1.3, horizontal: fixPadding * 2.0),
        child: const Text(
          "Order Food Now",
          style: extrabold18White,
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget reviews(List<ReviewModel> reviews) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: fixPadding * 2.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text("Reviews", style: bold16Black),
              ),
              widthSpace,
              InkWell(
                onTap: onViewAllReviewsTap,
                child: const Text("View All", style: bold12Primary),
              )
            ],
          ),
          heightBox(fixPadding * 0.75),
          ColumnBuilder(
            itemCount: reviews.length,
            itemBuilder: (context, index) {
              final review = reviews[index];
              final user = review.user;
              return Container(
                padding: const EdgeInsets.all(fixPadding),
                margin: const EdgeInsets.symmetric(vertical: fixPadding * 0.75),
                decoration: BoxDecoration(
                  color: whiteColor,
                  borderRadius: BorderRadius.circular(10.0),
                  boxShadow: boxShadow,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          height: 40.0,
                          width: 40.0,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: user.image != null
                                  ? NetworkImage(user.image!)
                                  : const AssetImage("assets/user-placeholder.png")
                              as ImageProvider,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        widthSpace,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                user.name,
                                style: semibold15Black,
                                overflow: TextOverflow.ellipsis,
                              ),
                              heightBox(fixPadding * 0.2),
                              Text(
                                review.createdAt,
                                style: semibold14Grey,
                                overflow: TextOverflow.ellipsis,
                              )
                            ],
                          ),
                        ),
                        widthSpace,
                        const Icon(
                          Icons.grade_rounded,
                          color: yellowColor,
                          size: 17.0,
                        ),
                        width5Space,
                        Text(
                          review.rating.toStringAsFixed(1),
                          style: medium14Black,
                        )
                      ],
                    ),
                    heightSpace,
                    Text(review.comment, style: medium14Grey)
                  ],
                ),
              );
            },
          )
        ],
      ),
    );
  }

  Widget mostPopularListContent(List<ProductModel> foods) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: fixPadding * 2.0),
          child: Text("Most Popular", style: bold16Black),
        ),
        SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(fixPadding),
          scrollDirection: Axis.horizontal,
          child: Row(
            children: List.generate(
              foods.length,
                  (index) {
                final food = foods[index];

                return GestureDetector(
                  onTap: () => onFoodTap(food),
                  child: Container(
                    width: 160,
                    margin: const EdgeInsets.symmetric(horizontal: fixPadding),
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
                          height: 78.0,
                          width: double.maxFinite,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.0),
                            image: DecorationImage(
                              image: (food.image != null && food.image!.isNotEmpty)
                                  ? NetworkImage("$storagePath${food.image!}")
                                  : const AssetImage("assets/placeholder_food.png") as ImageProvider,
                              fit: BoxFit.cover,
                            ),

                          ),
                        ),
                        heightSpace,
                        Text(
                          food.name,
                          style: semibold14Black,
                          overflow: TextOverflow.ellipsis,
                        ),
                        heightBox(fixPadding * 0.3),
                        Text(
                          food.recipe ?? '',
                          style: medium12Grey,
                          overflow: TextOverflow.ellipsis,
                        ),

                        heightBox(fixPadding * 0.3),
                        Text(
                          food.description ?? '',
                          style: medium12Black,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),

                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        )
      ],
    );
  }


  Widget description(String descriptionText) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Description",
          style: bold16Black,
        ),
        heightSpace,
        ReadMoreText(
          descriptionText,
          style: medium14Grey,
          trimLength: 100,
          trimExpandedText: "Show less",
          trimCollapsedText: "Read more",
          lessStyle: bold14Primary,
          moreStyle: bold14Primary,
        )
      ],
    );
  }

  Widget restaurantInfo(RestaurantDetailsModel restaurant) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                restaurant.name,
                style: bold18Black,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            widthSpace,
            const Icon(
              Icons.grade_rounded,
              size: 19.0,
              color: yellowColor,
            ),
            width5Space,
            Text(
              (restaurant.rate ?? 0).toStringAsFixed(1),
              style: medium14Black,
            )
          ],
        ),
        heightSpace,
        Text(
          '${restaurant.address.city}, ${restaurant.address.region}',
          style: medium16Grey,
          overflow: TextOverflow.ellipsis,
        )
      ],
    );
  }

  Widget restaurantLocation(double lat, double lang) {
    final isValidLocation = lat != 0.0 && lang != 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Location",
          style: bold16Black,
        ),
        heightSpace,
        height5Space,
        Container(
          height: 200,
          width: double.infinity,
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(10.0),
            boxShadow: boxShadow,
          ),
          child: isValidLocation
              ? GoogleMap(
            initialCameraPosition: CameraPosition(
              target: LatLng(lat, lang),
              zoom: 15,
            ),
            markers: allMarkers.toSet(),
            zoomControlsEnabled: true,
            myLocationButtonEnabled: false,
            onMapCreated: (controller) => mapCreated(controller, lat, lang),
            onTap: (_) {}, // منع تفاعل غير مقصود
          )
              : const Center(
            child: Text(
              "Location not available",
              style: TextStyle(color: Colors.grey),
            ),
          ),
        ),
      ],
    );
  }


  void mapCreated(GoogleMapController controller, double lat, double lang) {
    mapController = controller;
    marker(lat, lang);

    mapController!.animateCamera(
      CameraUpdate.newLatLngZoom(LatLng(lat, lang), 15),
    );
  }


  void marker(double lat, double lang) {
    allMarkers.clear();

    allMarkers.add(
      Marker(
        markerId: const MarkerId("restaurant"),
        position: LatLng(lat, lang),
        anchor: const Offset(0.5, 1.0),
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
        infoWindow: InfoWindow(
          title: widget.restaurant.name,
          snippet: widget.restaurant.address?.region ?? '',
        ),
      ),
    );

    if (mounted) {
      setState(() {});
    }
  }



  SliverAppBar header(Size size, BuildContext context) {
    return SliverAppBar(
      expandedHeight: size.height * 0.35,
      pinned: true,
      backgroundColor: primaryColor,
      centerTitle: false,
      automaticallyImplyLeading: false,
      titleSpacing: 0.0,
      title: headerIcons(context),
      flexibleSpace:FlexibleSpaceBar(
        background: widget.restaurant.coverImage != null
            ? Image.network(
          "$storagePath${widget.restaurant.coverImage!}",
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Image.asset(
            "assets/restaurantDetail/restaurant-image.png",
            fit: BoxFit.cover,
          ),
        )
            : Image.asset(
          "assets/restaurantDetail/restaurant-image.png",
          fit: BoxFit.cover,
        ),
      ),


    );
  }

  Widget headerIcons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: fixPadding * 1.5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          InkWell(
            onTap: onBackTap,
            child: Container(
              height: 35.0,
              width: 35.0,
              decoration: BoxDecoration(
                color: primaryColor,
                borderRadius: BorderRadius.circular(5.0),
              ),
              child: const Icon(
                Icons.west,
                color: whiteColor,
                size: 22.0,
              ),
            ),
          ),
          Row(
            children: [
              GestureDetector(
                onTap: onFavoriteRestaurantTap,
                child: Container(
                  height: 35.0,
                  width: 35.0,
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                  child: Icon(
                    isFavorite
                        ? CupertinoIcons.heart_fill
                        : CupertinoIcons.heart,
                    color: whiteColor,
                    size: 22.0,
                  ),
                ),
              ),
              widthSpace,
              widthSpace,
              InkWell(
                onTap: onShareTap,
                child: Container(
                  height: 35.0,
                  width: 35.0,
                  decoration: BoxDecoration(
                    color: primaryColor,
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                  child: const Icon(
                    Icons.share,
                    color: whiteColor,
                    size: 22.0,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
