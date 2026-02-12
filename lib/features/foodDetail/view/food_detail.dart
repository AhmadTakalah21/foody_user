import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pn_fl_foody_user/features/bottom_bar.dart';
import 'package:pn_fl_foody_user/features/cart/cubit/cart_cubit.dart';
import 'package:pn_fl_foody_user/features/foodDetail/cubit/food_detail_cubit.dart';
import 'package:pn_fl_foody_user/features/product/model/product_model.dart';
import 'package:pn_fl_foody_user/global/di/di.dart';
import 'package:pn_fl_foody_user/features/reviews/model/reviews_model.dart';
import 'package:pn_fl_foody_user/global/utils/app_colors.dart';
import 'package:pn_fl_foody_user/global/widgets/loading_indicator.dart';
import 'package:pn_fl_foody_user/global/widgets/main_error_widget.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';
import 'package:pn_fl_foody_user/widget/column_builder.dart';
import 'package:readmore/readmore.dart';
import 'package:share_plus/share_plus.dart';

import '../../../global/dio/dio_client.dart';
import '../../cart/model/cart_model.dart';
import '../../product/model/product_option_model.dart';
import '../../product/model/product_size_model.dart';

abstract class FoodDetailViewCallBacks {
  void increaseItemCount();
  void decreaseItemCount();
  void onAddToCartTap();
  void onFavoriteTap();
  void onViewAllReviewsTap();
  void onBackTap();
  Future<void> onShareTap();
  void onTryAgainTap();
}

class FoodDetailView extends StatelessWidget {
  final ProductModel product;

  const FoodDetailView({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => get<FoodDetailCubit>(),
      child: FoodDetailScreen(product: product),
    );
  }
}


class FoodDetailScreen extends StatefulWidget {
  final ProductModel product;
  const FoodDetailScreen({super.key, required this.product});

  @override
  State<FoodDetailScreen> createState() => _FoodDetailfeaturestate();
}

class _FoodDetailfeaturestate extends State<FoodDetailScreen>
    implements FoodDetailViewCallBacks {
  late final CartCubit cartCubit = context.read();
  //late final FoodDetailCubit foodDetailCubit = context.read();

  bool isProductLoaded = false;
  late ProductModel passedProduct;
  bool isFavorite = false;
  int totalItem = 1;

  List<ProductSizeModel> sizeList = [];
  int selectedSize = -1;
  List<ProductOptionModel> optionList = [];

  late FoodDetailCubit foodDetailCubit;

  @override
  void initState() {
    super.initState();
    foodDetailCubit = context.read<FoodDetailCubit>();
    passedProduct = widget.product;
    foodDetailCubit.loadProductDetails(passedProduct);
    isProductLoaded = true;
  }


  @override
  void decreaseItemCount() {
    if (totalItem > 1) {
      setState(() {
        totalItem--;
      });
    }
  }

  @override
  void increaseItemCount() {
    setState(() {
      totalItem++;
    });
  }

  @override
  void onAddToCartTap() async {
    final selected = optionList.where((e) => e.isSelected).toList();

    context.read<CartCubit>().addToCart(
      product: passedProduct,
      count: totalItem,
      selectedSize: sizeList.isNotEmpty && selectedSize >= 0
          ? sizeList[selectedSize]
          : null,
      selectedOptions: selected,
    );

    // سنستمع إلى النتيجة في BlocListener
  }


  @override
  void onBackTap() {
    Navigator.pop(context);
  }

  @override
  void onFavoriteTap() {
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
  Future<void> onShareTap() async {
    await Share.share(passedProduct.name);
  }

  @override
  void onViewAllReviewsTap() {
    Navigator.pushNamed(context, '/reviews', arguments: {
      "type": "food",
      "id": passedProduct.id,
    });
  }

  @override
  void onTryAgainTap() => foodDetailCubit.loadProductDetails(passedProduct);

  double calculateTotalPrice() {
    double basePrice = passedProduct.price ?? 0.0;

    if (sizeList.isNotEmpty && selectedSize >= 0) {
      basePrice = sizeList[selectedSize].price;
    }

    final optionsPrice = optionList
        .where((option) => option.isSelected)
        .fold<double>(0.0, (sum, option) => sum + (option.price ?? 0.0));

    return (basePrice + optionsPrice) * totalItem;
  }


  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    if (!isProductLoaded) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          header(screenSize, context),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    fixPadding * 2.0,
                    fixPadding * 2.0,
                    fixPadding * 2.0,
                    fixPadding * 1.25,
                  ),
                  child: BlocBuilder<FoodDetailCubit, FoodDetailState>(
                    builder: (context, state) {
                      if (state is ItemDetailsLoading) {
                        return const LoadingIndicator(color: AppColors.black);
                      } else if (state is ItemDetailsSuccess) {
                        if (sizeList.isEmpty) {
                          sizeList = state.product.productSizes;
                        }
                        if (optionList.isEmpty) {
                          optionList = state.product.productOptions;
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            foodInfo(state.product),
                            heightSpace,
                            heightSpace,
                            description(state.product.description ?? ''),
                            heightSpace,
                            heightSpace,
                            if (sizeList.isNotEmpty) selectSize(),
                            if (sizeList.isNotEmpty) ...[heightSpace, height5Space],
                            if (optionList.isNotEmpty) selectOptions(),
                            if (optionList.isNotEmpty) ...[heightSpace, height5Space],
                            reviews((state.product.review ?? []).cast<ReviewModel>()),
                          ],
                        );
                      } else if (state is ItemDetailsFail) {
                        return MainErrorWidget(
                          error: state.error,
                          onTryAgainTap: onTryAgainTap,
                        );
                      } else {
                        return const SizedBox.shrink();
                      }
                    },
                  ),
                ),
              ],
            ),
          )
        ],
      ),
      bottomNavigationBar: addToCart(),
    );
  }





  Widget addToCart() {
    final double price = calculateTotalPrice();
    final bool isValid = price > 0;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: fixPadding * 2.0,
        vertical: fixPadding * 1.5,
      ),
      width: double.maxFinite,
      color: primaryColor,
      child: Row(
        children: [
          Expanded(
            child: Text(
              isValid
                  ? "$totalItem Item (\$${price.toStringAsFixed(2)})"
                  : "Loading...",
              style: extrabold16White,
            ),
          ),
          widthSpace,
          InkWell(
            onTap: isValid
                ? () {
              onAddToCartTap();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const BottomBar(index: 3),
                ),
              );
            }
                : null,
            child: const Text(
              "Add To Cart",
              style: extrabold18White,
            ),
          )
        ],
      ),
    );
  }



  Widget reviews(List<ReviewModel> reviews) {
    if (reviews.isEmpty) {
      return const MainErrorWidget(error: "no_reviews");
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                "Reviews",
                style: bold16Black,
              ),
            ),
            widthSpace,
            InkWell(
              onTap: onViewAllReviewsTap,
              child: const Text(
                "View All",
                style: bold12Primary,
              ),
            )
          ],
        ),
        heightBox(fixPadding * 0.75),
        ColumnBuilder(
          itemCount: reviews.length,
          itemBuilder: (context, index) {
            final review = reviews[index];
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
                            image: review.image != null
                                ? NetworkImage(review.image!)
                                : const AssetImage('assets/user_default.png')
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
                              review.name ?? 'Anonymous',
                              style: semibold15Black,
                              overflow: TextOverflow.ellipsis,
                            ),
                            heightBox(fixPadding * 0.2),
                            Text(
                              review.createdAt ?? '',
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
                        review.rate.toStringAsFixed(1),
                        style: medium14Black,
                      )
                    ],
                  ),
                  heightSpace,
                  Text(
                    review.comment ?? '',
                    style: medium14Grey,
                  )
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget selectOptions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Select Options",
          style: bold16Black,
        ),
        heightSpace,
        ColumnBuilder(
          itemCount: optionList.length,
          itemBuilder: (context, index) {
            final option = optionList[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: fixPadding / 2),
              child: InkWell(
                splashColor: Colors.transparent,
                onTap: () {
                  setState(() {
                    option.isSelected = !(option.isSelected ?? false);
                  });
                },
                child: Row(
                  children: [
                    Container(
                      height: 20.0,
                      width: 20.0,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: (option.isSelected ?? false)
                            ? Border.all(color: primaryColor, width: 6.0)
                            : Border.all(color: greyD9Color),
                      ),
                    ),
                    widthSpace,
                    Expanded(
                      child: Text(
                        option.option,
                        style: medium14Black,
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget selectSize() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Select Size", style: bold16Black),
        heightSpace,
        ColumnBuilder(
          itemCount: sizeList.length,
          itemBuilder: (context, index) {
            final size = sizeList[index];
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: fixPadding / 2),
              child: InkWell(
                splashColor: Colors.transparent,
                onTap: () {
                  setState(() {
                    selectedSize = index;
                  });
                },
                child: Row(
                  children: [
                    Container(
                      height: 20.0,
                      width: 20.0,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: selectedSize == index
                            ? Border.all(color: primaryColor, width: 6.0)
                            : Border.all(color: greyD9Color),
                      ),
                    ),
                    widthSpace,
                    Expanded(
                      child: Text(
                        size.size,
                        style: medium14Black,
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget description(String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Description", style: bold16Black),
        heightSpace,
        ReadMoreText(
          description,
          trimLength: 100,
          style: medium14Grey,
          trimExpandedText: "Show less",
          trimCollapsedText: "Read more",
          lessStyle: bold14Primary,
          moreStyle: bold14Primary,
        )
      ],
    );
  }

  Widget foodInfo(ProductModel product) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(product.name, style: bold18Black)),
            widthSpace,
            const Icon(
              Icons.grade_rounded,
              size: 19.0,
              color: yellowColor,
            ),
            width5Space,
            Text((product.rate ?? 0.0).toStringAsFixed(2), style: medium14Black)
          ],
        ),
        heightSpace,
        if (product.recipe != null)
          Text(product.recipe!, style: medium16Grey),
        heightSpace,
        Row(
          children: [
            Expanded(
              child: Text(
                "\$${(product.price ?? 0.0).toStringAsFixed(2)}",
                style: semibold16Black,
              ),
            ),
            widthSpace,
            GestureDetector(
              onTap: decreaseItemCount,
              child: Container(
                height: 28.0,
                width: 28.0,
                decoration: BoxDecoration(
                  color: greyD9Color,
                  borderRadius: BorderRadius.circular(5.0),
                ),
                alignment: Alignment.center,
                child: const Icon(
                  Icons.remove,
                  color: blackColor,
                  size: 22.0,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: fixPadding),
              child: Text(
                "$totalItem",
                style: semibold16Black,
              ),
            ),
            GestureDetector(
              onTap: increaseItemCount,
              child: Container(
                height: 28.0,
                width: 28.0,
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(5.0),
                ),
                alignment: Alignment.center,
                child: const Icon(Icons.add, color: whiteColor, size: 22.0),
              ),
            )
          ],
        )
      ],
    );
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
      flexibleSpace: FlexibleSpaceBar(
        background: passedProduct.image != null
            ? Image.network(
          "$storagePath${passedProduct.image!}",
          fit: BoxFit.cover,
        )
            : Image.asset(
          'assets/placeholder.png',
          fit: BoxFit.cover,
        ),
      ),

    );
  }

  headerIcons(BuildContext context) {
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
                onTap: onFavoriteTap,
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
