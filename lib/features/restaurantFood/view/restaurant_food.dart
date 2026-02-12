import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:pn_fl_foody_user/features/product/model/product_model.dart';
import 'package:pn_fl_foody_user/features/restaurantFood/cubit/restaurant_food_cubit.dart';
import 'package:pn_fl_foody_user/global/di/di.dart';
import 'package:pn_fl_foody_user/theme/theme.dart';
import '../../../global/dio/dio_client.dart';
import '../../home/service/home_service.dart';
import '../../product/service/product_service.dart';
import '../../home/model/category_model.dart';

class RestaurantFoodView extends StatelessWidget {
  final int restaurantId;
  final String restaurantName;

  const RestaurantFoodView({
    super.key,
    required this.restaurantId,
    required this.restaurantName,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<HomeService>(create: (_) => get<HomeService>()),
        Provider<ProductService>(create: (_) => get<ProductService>()),
      ],
      child: BlocProvider(
        create: (context) => RestaurantFoodCubit(
          context.read<HomeService>(),
          context.read<ProductService>(),
        )..loadCategoriesAndFoods(restaurantId),
        child: RestaurantFoodScreen(
          restaurantId: restaurantId,
          restaurantName: restaurantName,
        ),
      ),
    );
  }
}

class RestaurantFoodScreen extends StatefulWidget {
  final int restaurantId;
  final String restaurantName;

  const RestaurantFoodScreen({
    super.key,
    required this.restaurantId,
    required this.restaurantName,
  });

  @override
  State<RestaurantFoodScreen> createState() => _RestaurantFoodScreenState();
}

class _RestaurantFoodScreenState extends State<RestaurantFoodScreen> {
  int selectedCategoryIndex = 0;
  int? selectedSubCategoryId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.restaurantName, style: bold18Black),
        leading: BackButton(color: blackColor),
        backgroundColor: whiteColor,
        elevation: 1,
      ),
      body: BlocBuilder<RestaurantFoodCubit, RestaurantFoodState>(
        builder: (context, state) {
          if (state is RestaurantFoodLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is RestaurantFoodFail) {
            return Center(child: Text('حدث خطأ: ${state.message}'));
          } else if (state is RestaurantFoodSuccess) {
            final categories = state.categories;

            if (categories.isEmpty) {
              return const Center(child: Text("لا توجد أصناف طعام متاحة لهذا المطعم."));
            }

            final index = selectedCategoryIndex < categories.length ? selectedCategoryIndex : 0;
            final selectedCategory = categories[index];

            final isSup = selectedCategory.category.isSup == true;
            final subCategories = isSup ? selectedCategory.subCategories : <CategoryModel>[];
            final selectedFoods = selectedSubCategoryId != null
                ? selectedCategory.foods.where((f) => f.category?.id == selectedSubCategoryId).toList()
                : selectedCategory.foods;

            return Column(
              children: [
                _buildCategorySelector(categories),
                if (isSup && subCategories.isNotEmpty)
                  _buildSubCategorySelector(subCategories),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () => context.read<RestaurantFoodCubit>().loadCategoriesAndFoods(widget.restaurantId),
                    child: selectedFoods.isEmpty
                        ? const Center(child: Text("لا توجد مواد طعام ضمن هذا التصنيف."))
                        : _buildFoodGrid(selectedFoods),
                  ),
                ),
              ],
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  Widget _buildCategorySelector(List<FoodCategoryModel> categories) {
    return SizedBox(
      height: 50,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: fixPadding),
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: fixPadding),
        itemBuilder: (context, index) {
          final isSelected = selectedCategoryIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategoryIndex = index;
                selectedSubCategoryId = null;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: fixPadding * 1.5, vertical: fixPadding * 0.7),
              decoration: BoxDecoration(
                color: isSelected ? primaryColor : recColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  categories[index].category.name,
                  style: isSelected ? bold14White : medium14Black,
                ),
              ),
            ),
          );
        },
      ),
    );
  }


  Widget _buildSubCategorySelector(List<CategoryModel> subCategories) {
    return SizedBox(
      height: 50,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: fixPadding),
        itemCount: subCategories.length,
        separatorBuilder: (_, __) => const SizedBox(width: fixPadding),
        itemBuilder: (context, index) {
          final subCat = subCategories[index];
          final isSelected = selectedSubCategoryId == subCat.id;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedSubCategoryId = subCat.id;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: fixPadding * 1.5, vertical: fixPadding * 0.7),
              decoration: BoxDecoration(
                color: isSelected ? primaryColor : recColor,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  subCat.name,
                  style: isSelected ? bold14White : medium14Black,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFoodGrid(List<ProductModel> foods) {
    return GridView.builder(
      padding: const EdgeInsets.all(fixPadding * 1.5),
      physics: const AlwaysScrollableScrollPhysics(),
      itemCount: foods.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: fixPadding * 1.2,
        mainAxisSpacing: fixPadding * 1.5,
        childAspectRatio: 0.74,
      ),
      itemBuilder: (context, index) {
        final food = foods[index];
        return GestureDetector(
          onTap: () => Navigator.pushNamed(
            context,
            '/foodDetail',
            arguments: food,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.circular(12),
              boxShadow: boxShadow,
            ),
            padding: const EdgeInsets.all(fixPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: 1.2,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      image: DecorationImage(
                        image: food.image != null && food.image!.isNotEmpty
                            ? NetworkImage("$storagePath${food.image!}")
                            : const AssetImage('assets/placeholder.png') as ImageProvider,
                        fit: BoxFit.cover,
                      ),


                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(food.name, style: semibold14Black, maxLines: 1, overflow: TextOverflow.ellipsis),
                Text(food.description ?? '', style: medium12Grey, maxLines: 1, overflow: TextOverflow.ellipsis),
                const Spacer(),
                Row(
                  children: [
                    const Icon(Icons.star, size: 14, color: yellowColor),
                    const SizedBox(width: 4),
                    Text(food.rate?.toStringAsFixed(1) ?? '-', style: medium12Black),
                    const Spacer(),
                    Text("\$${food.price?.toStringAsFixed(2) ?? '--'}", style: semibold14Black),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
